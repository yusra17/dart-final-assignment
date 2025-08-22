import 'dart:io';

void main() {
  String welcome = ("========welcome to the expense tracker==========");
  print(welcome);
  String? savedEmail;
  String? savedPassword;

  print("1.sign up");
  print("2.login ");
  print("3.exit");
  print("enter your choice:");
  String? choice = stdin.readLineSync();

  if (choice == "1") {
    print("enter your name:");
    String? name = stdin.readLineSync();
    print("enter your email:");
    String? email = stdin.readLineSync();
    if (email != null && email.contains('@') && !email.contains(' ')) {
      print("email is valid");
    } else {
      print("email invalid");
      return;
    }
    print("enter your password:");
    String? signuppassword = stdin.readLineSync();

    print("signup successful");
  }
  if (choice == "2") {
    print("enter your email:");
    String? email = stdin.readLineSync();
    if (email != null && !email.contains(' ') && email.contains('@'))
      ;
    else {
      print("email invalid,please try again");
      return;
    }
    print("enter your paasword:");
    String? password = stdin.readLineSync();
    print("login successful");
  }

  if (choice == "3") {
    print("exit successful");
    return;
  }
  ;
  print("========welcome to the expense tracker==========");
  Map<String, double> expenses = {};
  while (true) {
    print("1. new expenses");
    print("2.view all expenses");
    print("3.view total expenses");
    print("4.exit");
    print("enter your choice:");

    String? option = stdin.readLineSync();
    if (option == "1") {
      print("enter cateogery (food,travel,shopping,bill,etc):");
      String? cateogery = stdin.readLineSync();
      stdout.write("enter amount:");
      double? amount = double.tryParse(stdin.readLineSync()!);
      print("expense added successfully!");

      if (cateogery != null && amount != null) {
        expenses[cateogery] = (expenses[cateogery] ?? 0) + amount;
        print("expense added successfully!");
      } else {
        print("invalid input, try again.");
      }
    }
    if (option == "2") {
      print("\n--- Your Expenses ---");
      if (expenses.isEmpty) {
        print("No expenses added yet!");
      } else {
        expenses.forEach((category, amount) {
          print("$category : $amount");
        });
      }
    }

    if (option == "3") {
      double total = 0;
      expenses.forEach((key, value) {
        total += value;
      });
      print("Total Expenses = $total");
    }
    if (option == "4") {
      print("exit successfully");
      print("thank you!");
      return;
    }
  }
}

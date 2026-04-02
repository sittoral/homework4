int totalCalls = 0;

void greet() {
  totalCalls++;
  print("Hello! Welcome to Dart programming!");
}

void introduce(String name, int age) {
  totalCalls++;
  print("My name is $name and I am $age years old.");
}

int addNumbers(int a, int b) {
  totalCalls++;
  return a + b;
}

double calculateDiscount({
  required double price,
  double discount = 0,
  double tax = 0,
}) {
  totalCalls++;
  double finalPrice = price - (price * discount / 100) + (price * tax / 100);
  return finalPrice;
}

void main() {
  greet();
  greet();
  greet();

  introduce("Alex", 25);
  introduce("Maria", 30);
  introduce("John", 19);

  int sum1 = addNumbers(5, 8);
  print("Sum of 5 and 8 is $sum1");

  int sum2 = addNumbers(10, 15);
  print("Sum of 10 and 15 is $sum2");

  int sum3 = addNumbers(100, 200);
  print("Sum of 100 and 200 is $sum3");

  double price1 = calculateDiscount(price: 100);
  print("Final price: $price1");

  double price2 = calculateDiscount(price: 100, discount: 10);
  print("Final price: $price2");

  double price3 = calculateDiscount(price: 100, discount: 10, tax: 5);
  print("Final price: $price3");

  print("Total function calls: $totalCalls");
}
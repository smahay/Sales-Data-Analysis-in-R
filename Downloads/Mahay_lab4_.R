# This is a program that will generate sales data for the products.
# Author: Shivansh Mahay
# Date: 09/15/2024
# Purpose of program: The program will generate sales data of the given products.

# Step 1: Prepare the data
laptops <- c("Dell XPS 13", "Apple Macbook Air (M2)", "Lenovo Thinkpad X1 Carbon Gen 11", 
             "HP Spectre x360 14", "ASUS ROG Zephyrus G14", "Acer Aspire 5", "Microsoft Surface Laptop 5")

prices <- c(1250, 1400, 2000, 1450, 1800, 700, 1500)  # Prices of the laptops in U.S. dollars
quantity <- c(3000, 59430, 9548, 748, 58239, 4782, 92348)  # Quantity of each laptop sold last year

# Step 2: Find the average price of all the laptops
average_price <- mean(prices)

# Step 3: Find out how many laptop models were sold above the average price
laptops_sold_above_average_price <- sum(prices > average_price)

# Step 4: Find the total income of all the laptops sold above the average price
income_of_all_laptops_sold_above_average_price <- sum(prices[prices > average_price] * quantity[prices > average_price])

# Step 5: Find the total income of all the laptops
income_of_all_laptops <- prices * quantity

# Step 6: Find the total income from all laptop sales
total_income_from_all_laptops <- sum(income_of_all_laptops)

# Display results using "\n" for new lines
cat(sprintf("Average price: $%.2f\n", average_price))
cat(sprintf("How many laptops were sold above the average price: %d\n", laptops_sold_above_average_price))
cat(sprintf("The income of all the laptops sold above the average price: $%.2f\n", income_of_all_laptops_sold_above_average_price))
cat('Total income from each laptop model:\n')
for (i in 1:length(laptops)) {
  cat(sprintf('%s: $%.2f\n', laptops[i], income_of_all_laptops[i]))
}
cat(sprintf('Total income from all laptop sales: $%.2f\n', total_income_from_all_laptops))
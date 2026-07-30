-- Create Database

CREATE DATABASE swiggy_project;

-- Select Database

use swiggy_project;

-- Verify Imported Data

SELECT *
FROM swiggy_data
limit 5;

-- Count Total Records

SELECT count(*)as total_records
from swiggy_data;

-- Check Table Structure

show columns from swiggy_data;

-- Data cleaning:Check Null Values

SELECT
SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS state_null,
SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS city_null,
SUM(CASE WHEN `Order Date` IS NULL THEN 1 ELSE 0 END) AS order_date_null,
SUM(CASE WHEN `Restaurant Name` IS NULL THEN 1 ELSE 0 END) AS restaurant_null,
SUM(CASE WHEN `Dish Name` IS NULL THEN 1 ELSE 0 END) AS dish_null,
SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS category_null,
SUM(CASE WHEN `Price (INR)` IS NULL THEN 1 ELSE 0 END) AS price_null,
SUM(CASE WHEN Rating IS NULL THEN 1 ELSE 0 END) AS rating_null
FROM swiggy_data;

-- Data cleanin:Check Duplicate Values

SELECT
State,
City,
`Order Date`,
`Restaurant Name`,
`Dish Name`,
Category,
`Price (INR)`,
Rating,
COUNT(*) AS duplicate_count
FROM swiggy_data
GROUP BY
State,
City,
`Order Date`,
`Restaurant Name`,
`Dish Name`,
Category,
`Price (INR)`,
Rating
HAVING COUNT(*) > 1;

-- Data cleaning:Check Invalid ratings

SELECT *
FROM swiggy_data
WHERE Rating < 0 OR Rating > 5;

-- Data cleaning:Check Invalid Price

SELECT *
FROM swiggy_data
WHERE `Price (INR)` <= 0;

-- Data cleaning:Check Blank Restaurant Name

SELECT *
FROM swiggy_data
WHERE TRIM(`Restaurant Name`) = '';

-- Data cleaning:check blank dish name

SELECT *
FROM swiggy_data
WHERE TRIM(`Dish Name`) = '';

-- Price Analysis(MIN,MAX,AVG)

SELECT
MIN(`Price (INR)`) AS minimum_price,
MAX(`Price (INR)`) AS maximum_price,
ROUND(AVG(`Price (INR)`),2) AS average_price
FROM swiggy_data;

-- Rating Analysis(MIN,MAX,AVG)

SELECT
MIN(Rating) AS minimum_rating,
MAX(Rating) AS maximum_rating,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data;

-- Business question 1:Category wise total sales

SELECT
Category,
COUNT(*) AS `total_dishes`
FROM swiggy_data
GROUP BY Category
ORDER BY `total_dishes` DESC;

-- Business question 2:Average price by category

SELECT
Category,
ROUND(AVG(`Price (INR)`),2) AS average_price
FROM swiggy_data
GROUP BY Category
ORDER BY average_price DESC;

-- Business question 3:Average rating by category

SELECT
Category,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY Category
ORDER BY average_rating DESC;

-- Business question 4:Top 10 Highest Rated restaurants

SELECT
`Restaurant Name`,
MAX(Rating) AS highest_rating
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY highest_rating DESC
LIMIT 10;

-- Business question 5:Top 10 Most Expensive Dishes

SELECT
`Restaurant Name`,
`Dish Name`,
`Price (INR)`
FROM swiggy_data
ORDER BY `Price (INR)` DESC
LIMIT 10;

-- Business question 6:Top 19 Most Popular Dishes(Based on Rating Count)

SELECT
`Dish Name`,
SUM(`Rating Count`) AS total_rating_count
FROM swiggy_data
GROUP BY `Dish Name`
ORDER BY total_rating_count DESC
LIMIT 10;

-- Business question 7:Top 10 Restaurant By Average Rating

SELECT
`Restaurant Name`,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY average_rating DESC
LIMIT 10;

-- Business question 8:Top 10 Restaurants with Highest Number of Menu Items

SELECT
`Restaurant Name`,
COUNT(`Dish Name`) AS total_dishes
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY `total_dishes` DESC
LIMIT 10;

-- Business question 9:Highest Revenue Potential Restaurants

SELECT
`Restaurant Name`,
SUM(`Price (INR)`) AS total_menu_value
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY total_menu_value DESC
LIMIT 10;

-- Business question 10:Top 10 Highest Rated Dishes

SELECT
`Dish Name`,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY `Dish Name`
ORDER BY average_rating DESC
LIMIT 10;

-- Business question 11:Category-Wise Total Restaurants

SELECT
Category,
COUNT(DISTINCT `Restaurant Name`) AS total_restaurants
FROM swiggy_data
GROUP BY Category
ORDER BY total_restaurants DESC;

-- Business question 12:Premium Dishes(Price>Average Price)

SELECT
`Restaurant Name`,
`Dish Name`,
`Price (INR)`
FROM swiggy_data
WHERE `Price (INR)` >
(
    SELECT AVG(`Price (INR)`)
    FROM swiggy_data
)
ORDER BY `Price (INR)` DESC;

-- Business question 13:Rating Category(CASE WHEN)

SELECT
`Restaurant Name`,
`Dish Name`,
Rating,
CASE
    WHEN Rating >= 4.5 THEN 'Excellent'
    WHEN Rating >= 4.0 THEN 'Good'
    WHEN Rating >= 3.5 THEN 'Average'
    ELSE 'Poor'
END AS Rating_Category
FROM swiggy_data;

-- Business question 14:Top 10 Cheapest Dishes

SELECT
`Restaurant Name`
`Dish Name`,
`Price (INR)`
FROM swiggy_data
ORDER BY `Price (INR)` ASC
LIMIT 10;

-- Business question 15:Number Of Dishes In Each Restaurant

SELECT
`Restaurant Name`,
COUNT(`Dish Name`) AS total_dishes
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY total_dishes DESC;

-- Business question 16:Average Dish Price In  Each Restaurant

SELECT
`Restaurant Name`,
ROUND(AVG(`Price (INR)`),2) AS average_price
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY average_price DESC;

-- Business question 17:Rank Restaurants by Average Rating (Window Function)

SELECT
`Restaurant Name`,
ROUND(AVG(Rating),2) AS average_rating,
DENSE_RANK() OVER (ORDER BY AVG(Rating) DESC) AS restaurant_rank
FROM swiggy_data
GROUP BY `Restaurant Name`;

-- Business question 18:Restaurants Above Overall Average Rating (Subquery)

SELECT
`Restaurant Name`,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY `Restaurant Name`
HAVING AVG(Rating) >
(
    SELECT AVG(Rating)
    FROM swiggy_data
)
ORDER BY average_rating DESC;

-- Business question 19:Price Category(CASE WHEN)

SELECT
`Restaurant Name`,
`Dish Name`,
`Price (INR)`,
CASE
    WHEN `Price (INR)` >= 500 THEN 'Premium'
    WHEN `Price (INR)` >= 200 THEN 'Mid Range'
    ELSE 'Budget'
END AS Price_Category
FROM swiggy_data;

-- Business question 20:Top 5 Category By Average Rating

SELECT
Category,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY Category
ORDER BY average_rating DESC
LIMIT 5;

-- Business question 21:Number of Dishes In Each Price Category

SELECT
CASE
    WHEN `Price (INR)` >= 500 THEN 'Premium'
    WHEN `Price (INR)` >= 200 THEN 'Mid Range'
    ELSE 'Budget'
END AS Price_Category,
COUNT(*) AS `total_dishes`
FROM swiggy_data
GROUP BY Price_Category;

-- Business question 22:Top 5 Restaurants with Highest Average Price and Rating

SELECT
`Restaurant Name`,
ROUND(AVG(`Price (INR)`),2) AS average_price,
ROUND(AVG(Rating),2) AS average_rating
FROM swiggy_data
GROUP BY `Restaurant Name`
ORDER BY average_rating DESC, average_price DESC
LIMIT 5;
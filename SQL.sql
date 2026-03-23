USE zomato_database;

# 1. Build a Country Map Table 

CREATE TABLE country_map (
    country_code INT PRIMARY KEY,
    country_name VARCHAR(50)
);

INSERT INTO country_map (country_code, country_name) VALUES 
(1, 'India'),
(14, 'Australia'),
(30, 'Brazil'),
(37, 'Canada'),
(94, 'Indonesia'),
(148, 'New Zealand'),
(162, 'Philippines'),
(166, 'Qatar'),
(184, 'Singapore'),
(189, 'South Africa'),
(191, 'Sri Lanka'),
(208, 'Turkey'),
(214, 'UAE'),
(215, 'United Kingdom'),
(216, 'United States');

SELECT * FROM country_map;



# 5. Count of Resturants based on Average Ratings
SELECT
    Rating,
    COUNT(RestaurantID) AS NumberOfRestaurants
FROM `zomato project`
GROUP BY Rating
ORDER BY Rating;

# 6. Create buckets based on Average Price of reasonable size and find out how many resturants falls in each buckets
SELECT
    CASE
        WHEN Average_Cost_for_two BETWEEN 0 AND 25 THEN '0-25'
        WHEN Average_Cost_for_two BETWEEN 26 AND 50 THEN '26-50'
        WHEN Average_Cost_for_two BETWEEN 51 AND 75 THEN '51-75'
        WHEN Average_Cost_for_two BETWEEN 76 AND 100 THEN '76-100'
        ELSE '100+' 
    END AS CostBucket,

    COUNT(*) AS RestaurantCount,

    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `zomato project`),
        2
    ) AS SharePercentage

FROM `zomato project`
GROUP BY CostBucket
ORDER BY 
    CASE
        WHEN CostBucket = '0-25' THEN 1
        WHEN CostBucket = '26-50' THEN 2
        WHEN CostBucket = '51-75' THEN 3
        WHEN CostBucket = '76-100' THEN 4
        ELSE 5
    END;

# 7. Percentage of Resturants based on "Has_Table_booking"
SELECT
    Has_Table_booking,
    COUNT(*) AS RestaurantCount,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `zomato project`),
        2
    ) AS SharePercentage
FROM `zomato project`
GROUP BY Has_Table_booking
ORDER BY Has_Table_booking;


# 8. Percentage of Resturants based on "Has_Online_delivery"
SELECT
    Has_Online_delivery,
    COUNT(*) AS RestaurantCount,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `zomato project`),
        2
    ) AS SharePercentage
FROM `zomato project`
GROUP BY Has_Online_delivery
ORDER BY Has_Online_delivery;



SQL/Indian_Tech_jobs_analysis.sql
/*
=========================================================
Indian Tech Jobs 2026 — SQL Analysis
=========================================================

Dataset:
23,201 Indian technology job postings

Database:
IndianTechJobs2026

Table:
dbo.indian_tech_jobs_2026_sql_import

Tools:
SQL Server / SSMS

Purpose:
Analyze hiring demand, salary patterns, experience,
locations, work modes, skill domains, and fresher
opportunities.
=========================================================
*/


USE IndianTechJobs2026;
GO


-- =====================================================
-- 1. DATASET OVERVIEW
-- =====================================================

SELECT
    COUNT(*) AS Total_Job_Postings,
    COUNT(DISTINCT company_name) AS Unique_Companies
FROM dbo.indian_tech_jobs_2026_sql_import;
-- =====================================================
-- QUESTION 1: Which technology roles have the
-- highest hiring demand?
-- =====================================================

SELECT
    role_category,
    COUNT(*) AS Total_Jobs
FROM dbo.indian_tech_jobs_2026_sql_import
GROUP BY role_category
ORDER BY Total_Jobs DESC;
-- =====================================================
-- QUESTION 2: Which cities have the highest
-- hiring demand?
-- =====================================================

SELECT
    scraped_city,
    COUNT(*) AS Total_Jobs
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE scraped_city IS NOT NULL
GROUP BY scraped_city
ORDER BY Total_Jobs DESC;
-- =====================================================
-- QUESTION 3: Which roles have the highest
-- average disclosed salary?
-- =====================================================

SELECT
    role_category,
    COUNT(*) AS Salary_Disclosed_Jobs,
    ROUND(AVG(salary_midpoint_lpa), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE salary_disclosed = 1
  AND salary_midpoint_lpa IS NOT NULL
GROUP BY role_category
ORDER BY Avg_Disclosed_Salary_LPA DESC;
-- =====================================================
-- QUESTION 4: How does average salary change
-- with experience level?
-- =====================================================

SELECT
    experience_tier,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
GROUP BY experience_tier
ORDER BY
    CASE experience_tier
        WHEN 'Fresher' THEN 1
        WHEN 'Junior (0-2 Yrs)' THEN 2
        WHEN 'Mid (3-5 Yrs)' THEN 3
        WHEN 'Senior (6-8 Yrs)' THEN 4
        WHEN 'Lead/Architect (9+ Yrs)' THEN 5
    END;
-- =====================================================
-- QUESTION 5: How does salary change with experience
-- across major technology roles?
-- =====================================================

SELECT
    experience_tier,
    role_category,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE role_category IN (
    'Data Scientist',
    'Data Analyst',
    'Business Analyst',
    'Machine Learning Engineer',
    'Data Engineer',
    'Python Developer'
)
GROUP BY
    experience_tier,
    role_category
ORDER BY
    experience_tier,
    Avg_Disclosed_Salary_LPA DESC;
-- =====================================================
-- QUESTION 6: How does Data Scientist salary
-- change with experience?
-- =====================================================

SELECT
    experience_tier,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE role_category = 'Data Scientist'
GROUP BY experience_tier
ORDER BY
    CASE experience_tier
        WHEN 'Fresher' THEN 1
        WHEN 'Junior (0-2 Yrs)' THEN 2
        WHEN 'Mid (3-5 Yrs)' THEN 3
        WHEN 'Senior (6-8 Yrs)' THEN 4
        WHEN 'Lead/Architect (9+ Yrs)' THEN 5
    END;
-- =====================================================
-- QUESTION 7: Which skill domains have the
-- highest hiring demand?
-- =====================================================

SELECT
    skill_domain,
    COUNT(*) AS Total_Jobs
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE skill_domain IS NOT NULL
GROUP BY skill_domain
ORDER BY Total_Jobs DESC;
-- =====================================================
-- QUESTION 8: Which skill domains offer the
-- highest average disclosed salaries?
-- =====================================================

SELECT
    skill_domain,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE skill_domain IS NOT NULL
GROUP BY skill_domain
ORDER BY Avg_Disclosed_Salary_LPA DESC;
-- =====================================================
-- QUESTION 9: How do job availability, salary
-- disclosure, and salary differ by work mode?
-- =====================================================

SELECT
    work_mode,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(
        100.0 * SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Salary_Disclosure_Percentage,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
GROUP BY work_mode
ORDER BY Avg_Disclosed_Salary_LPA DESC;
-- =====================================================
-- QUESTION 10: How does company size relate to
-- salary disclosure and average salary?
-- =====================================================

SELECT
    company_size_bucket,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END) AS Salary_Disclosed_Jobs,
    ROUND(
        100.0 * SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Salary_Disclosure_Percentage,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Disclosed_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
GROUP BY company_size_bucket
ORDER BY Avg_Disclosed_Salary_LPA DESC;
-- =====================================================
-- QUESTION 11: Which roles provide the strongest
-- opportunities for freshers?
-- =====================================================

SELECT
    role_category,
    COUNT(*) AS Total_Jobs,
    SUM(CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END)
        AS Fresher_Friendly_Jobs,
    ROUND(
        100.0 * SUM(CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Fresher_Friendly_Percentage
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE role_category IN (
    'Data Analyst',
    'Data Scientist',
    'Business Analyst',
    'Machine Learning Engineer',
    'Python Developer',
    'Data Engineer'
)
GROUP BY role_category
ORDER BY Fresher_Friendly_Jobs DESC;
-- =====================================================
-- QUESTION 12: Which cities have the highest number
-- of fresher-friendly opportunities?
-- =====================================================

SELECT
    scraped_city,
    SUM(CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END)
        AS Fresher_Friendly_Jobs
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE scraped_city IS NOT NULL
GROUP BY scraped_city
ORDER BY Fresher_Friendly_Jobs DESC;
-- =====================================================
-- QUESTION 13: What is the average disclosed salary
-- for freshers across major roles?
-- =====================================================

SELECT
    role_category,
    COUNT(*) AS Total_Fresher_Jobs,
    SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END)
        AS Salary_Disclosed_Jobs,
    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Fresher_Salary_LPA
FROM dbo.indian_tech_jobs_2026_sql_import
WHERE experience_tier = 'Fresher'
GROUP BY role_category
ORDER BY Avg_Fresher_Salary_LPA DESC;
-- =====================================================
-- QUESTION 14: Which roles provide the best balance
-- between demand, salary, and fresher accessibility?
-- =====================================================

SELECT
    role_category,
    COUNT(*) AS Total_Jobs,

    ROUND(AVG(CASE
        WHEN salary_disclosed = 1 THEN salary_midpoint_lpa
    END), 2) AS Avg_Salary_LPA,

    ROUND(
        100.0 * SUM(CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Salary_Disclosure_Percentage,

    SUM(CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END)
        AS Fresher_Friendly_Jobs,

    ROUND(
        100.0 * SUM(CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Fresher_Friendly_Percentage

FROM dbo.indian_tech_jobs_2026_sql_import

WHERE role_category IN (
    'Data Analyst',
    'Data Scientist',
    'Business Analyst',
    'Machine Learning Engineer',
    'Python Developer',
    'Data Engineer'
)

GROUP BY role_category
ORDER BY Total_Jobs DESC;
-- =====================================================
-- QUESTION 15: Overall ranking of technology roles
-- based on demand, salary, disclosure, and
-- fresher accessibility
-- =====================================================

WITH RoleMetrics AS
(
    SELECT
        role_category,

        COUNT(*) AS Total_Jobs,

        ROUND(
            AVG(CASE
                WHEN salary_disclosed = 1
                THEN salary_midpoint_lpa
            END), 2
        ) AS Avg_Salary_LPA,

        ROUND(
            100.0 * SUM(
                CASE WHEN salary_disclosed = 1 THEN 1 ELSE 0 END
            ) / COUNT(*), 2
        ) AS Salary_Disclosure_Percentage,

        SUM(
            CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END
        ) AS Fresher_Friendly_Jobs,

        ROUND(
            100.0 * SUM(
                CASE WHEN is_fresher_friendly = 1 THEN 1 ELSE 0 END
            ) / COUNT(*), 2
        ) AS Fresher_Friendly_Percentage

    FROM dbo.indian_tech_jobs_2026_sql_import

    WHERE role_category IN (
        'Data Analyst',
        'Data Scientist',
        'Business Analyst',
        'Machine Learning Engineer',
        'Python Developer',
        'Data Engineer'
    )

    GROUP BY role_category
),

RankedRoles AS
(
    SELECT
        *,
        RANK() OVER (ORDER BY Total_Jobs DESC) AS Demand_Rank,
        RANK() OVER (ORDER BY Avg_Salary_LPA DESC) AS Salary_Rank,
        RANK() OVER (ORDER BY Salary_Disclosure_Percentage DESC)
            AS Disclosure_Rank,
        RANK() OVER (ORDER BY Fresher_Friendly_Percentage DESC)
            AS Fresher_Access_Rank
    FROM RoleMetrics
)

SELECT
    role_category,
    Total_Jobs,
    Avg_Salary_LPA,
    Salary_Disclosure_Percentage,
    Fresher_Friendly_Percentage,
    Demand_Rank,
    Salary_Rank,
    Disclosure_Rank,
    Fresher_Access_Rank,

    ROUND(
        (
            Demand_Rank
            + Salary_Rank
            + Disclosure_Rank
            + Fresher_Access_Rank
        ) / 4.0, 2
    ) AS Overall_Average_Rank

FROM RankedRoles

ORDER BY Overall_Average_Rank;

Feature: User Account Management

@regression
Scenario: User registration
    Given I am on the Demoblaze homepage
    When I click on "Sign up"
    And I register with username "nagendra04" and password "Admin@123"
    Then I should see an alert "This user already exist."

@sanity
Scenario: User login
    Given I am on the Demoblaze homepage
    When I click on the "Log in"
    And I login with username "nagendra04" and password "Admin@123"
    Then I should see a welcome message with username "nagendra04"

@sanity
Scenario: Profile cannot be changed directly (site lacks profile)
    Given I am logged in as "nagendra04"
    Then there is no profile management functionality

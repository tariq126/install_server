#!/bin/bash

# 1. Update Packages
echo "Updating system..."
sudo apt-get update -y

# 2. Install Apache
echo "Installing Apache..."
sudo apt-get install apache2 -y
sudo systemctl enable apache2
sudo systemctl start apache2

# 3. Install MySQL
echo "Installing MySQL..."
sudo apt-get install mysql-server -y

# 4. Install PHP
echo "Installing PHP..."
sudo apt-get install php libapache2-mod-php php-mysql -y

# 5. Create Test File
echo "<?php phpinfo(); ?>" | sudo tee /var/www/html/info.php

echo "Installation Complete! Visit http://localhost/info.php"

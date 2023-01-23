From: "fballiano" <fballiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 20:27:47 +0000
Message-ID: <212296.c1400936837@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1400936837
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fab@MBP-Fab ~/P/nixpkgs (magerun)> nix-build -A n98-magerun
/nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0
```

and I can run it perfectly:

```
fab@MBP-Fab ~/P/nixpkgs (magerun)> /nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/bin/n98-magerun 

Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 290
Options:
  -h, --help                 Display this help message
  -q, --quiet                Do not output any message
  -V, --version              Display this application version
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --ansi                 Force ANSI output
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --no-ansi              Disable ANSI output
  -n, --no-interaction       Do not ask any interactive question
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --root-dir[=ROOT-DIR]  Force magento root dir. No auto detection
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --skip-config          Do not load any custom config.
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --skip-root-check      Do not check if n98-magerun runs as root
Deprecated: strlen(): Passing null to parameter #1 ($string) of type string is deprecated in phar:///nix/store/5wlyqzgmc4gcmi1yqj1zlf6ij4z1blwq-n98-magerun-2.3.0/libexec/n98-magerun/n98-magerun.phar/vendor/symfony/console/Descriptor/TextDescriptor.php on line 120

      --developer-mode       Instantiate Magento in Developer Mode
  -v|vv|vvv, --verbose       Increase the verbosity of messages: 1 for normal output, 2 for more verbose output and 3 for debug

Available commands:
  help                               Displays help for a command
  i                                  Installs the project dependencies from the composer.lock file if present, or falls back on the composer.json.
  install                            Install magento
  list                               Lists commands
  mysql-client                       Opens mysql client by database config from local.xml
  open-browser                       Open current project in browser (experimental)
  script                             Runs multiple n98-magerun commands
  self-update                        Updates n98-magerun.phar to the latest version.
  selfupdate                         Updates n98-magerun.phar to the latest version.
  shell                              Runs n98-magerun as shell
  u                                  Upgrades your dependencies to the latest version according to composer.json, and updates the composer.lock file.
  uninstall                          Uninstall magento (drops database and empties current folder or folder set via installationFolder)
  upgrade                            Upgrades your dependencies to the latest version according to composer.json, and updates the composer.lock file.
 admin
  admin:notifications                Toggles admin notifications
  admin:user:change-password         Changes the password of a adminhtml user.
  admin:user:change-status           Set active status of an adminhtml user. If no option is set the status will be toggled.
  admin:user:create                  Create admin user.
  admin:user:delete                  Delete the account of a adminhtml user.
  admin:user:list                    List admin users.
 cache
  cache:clean                        Clean magento cache
  cache:dir:flush                    Flush (empty) Magento cache directory
  cache:disable                      Disables magento caches
  cache:enable                       Enables magento caches
  cache:flush                        Flush magento cache storage
  cache:list                         Lists all magento caches
  cache:report                       View inside the cache
  cache:view                         Prints a cache entry
 category
  category:create:dummy              Create a dummy category
 cms
  cms:block:list                     List all cms blocks
  cms:block:toggle                   Toggle a cms block
 composer
  composer:diagnose                  Diagnoses the system to identify common errors.
  composer:init                      Creates a basic composer.json file in current directory.
  composer:install                   Installs the project dependencies from the composer.lock file if present, or falls back on the composer.json.
  composer:require                   Adds required packages to your composer.json and installs them.
  composer:search                    Searches for packages.
  composer:update                    Upgrades your dependencies to the latest version according to composer.json, and updates the composer.lock file.
  composer:validate                  Validates a composer.json and composer.lock.
 config
  config:delete                      Deletes a store config item
  config:dump                        Dump merged xml config
  config:get                         Get a core config item
  config:search                      Search system configuration descriptions.
  config:set                         Set a core config item
 customer
  customer:change-password           Changes the password of a customer.
  customer:create                    Creates a new customer/user for shop frontend.
  customer:create:dummy              Generate dummy customers. You can specify a count and a locale.
  customer:delete                    Delete Customer/s
  customer:info                      Loads basic customer info by email address.
  customer:list                      Lists customers
 db
  db:console                         Opens mysql client by database config from local.xml
  db:create                          Create currently configured database
  db:drop                            Drop current database
  db:dump                            Dumps database with mysqldump cli client
  db:import                          Imports database with mysql cli client according to database defined in local.xml
  db:info                            Dumps database informations
  db:maintain:check-tables           Check database tables
  db:query                           Executes an SQL query on the database defined in local.xml
  db:status                          Shows important server status information or custom selected status values
  db:variables                       Shows important variables or custom selected
 design
  design:demo-notice                 Toggles demo store notice for a store view
 dev
  dev:class:lookup                   Resolves a grouped class name
  dev:code:model:method              Code annotations: Reads the columns from a table and writes the getter and setter methods into the class file for @methods.
  dev:console                        Opens PHP interactive shell with initialized Mage::app() (Experimental)
  dev:email-template:usage           Display database transactional email template usage
  dev:ide:phpstorm:meta              Generates meta data file for PhpStorm auto completion (default version : 2019.1+)
  dev:log                            Toggle development log (system.log, exception.log)
  dev:log:db                         Turn on/off database query logging
  dev:log:size                       Get size of log file
  dev:merge-css                      Toggles CSS Merging
  dev:merge-js                       Toggles JS Merging
  dev:module:create                  Create and register a new magento module.
  dev:module:dependencies:from       Show list of modules which depend on %s module
  dev:module:dependencies:on         Show list of modules which given module depends on
  dev:module:disable                 Disable a module or all modules in codePool
  dev:module:enable                  Enable a module or all modules in codePool
  dev:module:list                    List all installed modules
  dev:module:observer:list           Lists all registered observers
  dev:module:rewrite:conflicts       Lists all magento rewrite conflicts
  dev:module:rewrite:list            Lists all magento rewrites
  dev:module:update                  Update a Magento module.
  dev:profiler                       Toggles profiler for debugging
  dev:report:count                   Get count of report files
  dev:setup:script:attribute         Creates attribute script for a given attribute code
  dev:symlinks                       Toggle allow symlinks setting
  dev:template-hints                 Toggles template hints
  dev:template-hints-blocks          Toggles template hints block names
  dev:theme:duplicates               Find duplicate files (templates, layout, locale, etc.) between two themes.
  dev:theme:info                     Displays settings of current design on particular store view
  dev:theme:list                     Lists all available themes
  dev:translate:admin                Toggle inline translation tool for admin
  dev:translate:export               Export inline translations
  dev:translate:set                  Adds a translation to core_translate table. Globally for locale
  dev:translate:shop                 Toggle inline translation tool for shop
 eav
  eav:attribute:create-dummy-values  Create a dummy values for dropdown attributes
  eav:attribute:list                 Lists all EAV attributes
  eav:attribute:remove               Removes attribute for a given attribute code
  eav:attribute:view                 View informations about an EAV attribute
 extension
  extension:download                 Download magento-connect package
  extension:install                  Install magento-connect package
  extension:list                     List magento connection extensions
  extension:search                   List magento connection extensions
  extension:upgrade                  Upgrade magento-connect package
  extension:validate                 Reads Magento Connect Config, and checks that installed package files are really there
 index
  index:list                         Lists all magento indexes
  index:reindex                      Reindex a magento index by code
  index:reindex:all                  Reindex all magento indexes
 local-config
  local-config:generate              Generates local.xml config
 media
  media:cache:image:clear            Clears image cache
  media:cache:jscss:clear            Clears JS/CSS cache
  media:dump                         Creates an archive with content of media folder.
 script
  script:repo:list                   Lists all scripts in repository
  script:repo:run                    Run script from repository
 sys
  sys:check                          Checks Magento System
  sys:cron:history                   Last executed cronjobs with status.
  sys:cron:list                      Lists all cronjobs
  sys:cron:run                       Runs a cronjob by job code
  sys:info                           Prints infos about the current magento system.
  sys:maintenance                    Toggles maintenance mode.
  sys:modules:list                   List all installed modules
  sys:setup:change-version           Change module setup resource version
  sys:setup:compare-versions         Compare module version with core_resource table.
  sys:setup:incremental              List new setup scripts to run, then runs one script
  sys:setup:remove                   Remove module setup resource entry
  sys:setup:run                      Runs all new setup scripts.
  sys:store:config:base-url:list     Lists all base urls
  sys:store:list                     Lists all installed store-views
  sys:url:list                       Get all urls.
  sys:website:list                   Lists all websites
```

apart from the deprecations but that's becuse I'm running it with my homebrew php version

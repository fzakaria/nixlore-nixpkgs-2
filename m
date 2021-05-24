From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] phpExtensions.dom: fix build
Date: Mon, 24 May 2021 08:35:17 +0000
Message-ID: <124231.c846880750@nixpkgs.nixlore.dev>
In-Reply-To: <124231@nixpkgs.nixlore.dev>
References: <124231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124231#issuecomment-846880750
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124231` at 2bffd5fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- php73Extensions.pcs
- php73Packages.phpmd
- php74Extensions.pcs
- php80Extensions.pcs

  4 packages skipped due to time constraints:

- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- pulseeffects-legacy
- pulseeffects-pw
- unit

  248 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php73Extensions.bcmath
- php73Extensions.bz2
- php73Extensions.calendar
- php73Extensions.couchbase
- php73Extensions.ctype
- php73Extensions.curl
- php73Extensions.dba
- php73Extensions.dom
- php73Extensions.enchant
- php73Extensions.event
- php73Extensions.exif
- php73Extensions.fileinfo
- php73Extensions.filter
- php73Extensions.ftp
- php73Extensions.gd
- php73Extensions.gettext
- php73Extensions.gmp
- php73Extensions.hash
- php73Extensions.iconv
- php73Extensions.imap
- php73Extensions.intl
- php73Extensions.json
- php73Extensions.ldap
- php73Extensions.mailparse
- php73Extensions.mbstring
- php73Extensions.memcached
- php73Extensions.mysqli
- php73Extensions.mysqlnd
- php73Extensions.opcache
- php73Extensions.openssl
- php73Extensions.pcntl
- php73Extensions.pdo
- php73Extensions.pdo_dblib
- php73Extensions.pdo_mysql
- php73Extensions.pdo_oci
- php73Extensions.pdo_odbc
- php73Extensions.pdo_pgsql
- php73Extensions.pdo_sqlite
- php73Extensions.pdo_sqlsrv
- php73Extensions.pgsql
- php73Extensions.posix
- php73Extensions.pspell
- php73Extensions.readline
- php73Extensions.redis
- php73Extensions.session
- php73Extensions.shmop
- php73Extensions.simplexml
- php73Extensions.snmp
- php73Extensions.soap
- php73Extensions.sockets
- php73Extensions.sodium
- php73Extensions.sqlite3
- php73Extensions.swoole
- php73Extensions.sysvmsg
- php73Extensions.sysvsem
- php73Extensions.sysvshm
- php73Extensions.tidy
- php73Extensions.tokenizer
- php73Extensions.wddx
- php73Extensions.xml
- php73Extensions.xmlreader
- php73Extensions.xmlrpc
- php73Extensions.xmlwriter
- php73Extensions.xsl
- php73Extensions.zend_test
- php73Extensions.zip
- php73Extensions.zlib
- php73Packages.box
- php73Packages.composer
- php73Packages.composer1
- php73Packages.deployer
- php73Packages.php-cs-fixer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpstan
- php73Packages.psalm
- php73Packages.psysh
- php74Extensions.bcmath
- php74Extensions.bz2
- php74Extensions.calendar
- php74Extensions.couchbase
- php74Extensions.ctype
- php74Extensions.curl
- php74Extensions.dba
- php74Extensions.dom
- php74Extensions.enchant
- php74Extensions.event
- php74Extensions.exif
- php74Extensions.ffi
- php74Extensions.fileinfo
- php74Extensions.filter
- php74Extensions.ftp
- php74Extensions.gd
- php74Extensions.gettext
- php74Extensions.gmp
- php74Extensions.iconv
- php74Extensions.imap
- php74Extensions.intl
- php74Extensions.json
- php74Extensions.ldap
- php74Extensions.mailparse
- php74Extensions.mbstring
- php74Extensions.memcached
- php74Extensions.mysqli
- php74Extensions.mysqlnd
- php74Extensions.opcache
- php74Extensions.openssl
- php74Extensions.pcntl
- php74Extensions.pdo
- php74Extensions.pdo_dblib
- php74Extensions.pdo_mysql
- php74Extensions.pdo_oci
- php74Extensions.pdo_odbc
- php74Extensions.pdo_pgsql
- php74Extensions.pdo_sqlite
- php74Extensions.pdo_sqlsrv
- php74Extensions.pgsql
- php74Extensions.posix
- php74Extensions.pspell
- php74Extensions.readline
- php74Extensions.redis
- php74Extensions.session
- php74Extensions.shmop
- php74Extensions.simplexml
- php74Extensions.snmp
- php74Extensions.soap
- php74Extensions.sockets
- php74Extensions.sodium
- php74Extensions.sqlite3
- php74Extensions.sysvmsg
- php74Extensions.sysvsem
- php74Extensions.sysvshm
- php74Extensions.tidy
- php74Extensions.tokenizer
- php74Extensions.xml
- php74Extensions.xmlreader
- php74Extensions.xmlrpc
- php74Extensions.xmlwriter
- php74Extensions.xsl
- php74Extensions.zend_test
- php74Extensions.zip
- php74Extensions.zlib
- php74Packages.box
- php74Packages.composer
- php74Packages.composer1
- php74Packages.deployer
- php74Packages.php-cs-fixer
- php74Packages.php-parallel-lint
- php74Packages.phpcbf
- php74Packages.phpcs
- php74Packages.phpmd
- php74Packages.phpstan
- php74Packages.psalm
- php74Packages.psysh
- php80
- php80Extensions.bcmath
- php80Extensions.bz2
- php80Extensions.calendar
- php80Extensions.ctype
- php80Extensions.curl
- php80Extensions.dba
- php80Extensions.dom
- php80Extensions.enchant
- php80Extensions.event
- php80Extensions.exif
- php80Extensions.ffi
- php80Extensions.fileinfo
- php80Extensions.filter
- php80Extensions.ftp
- php80Extensions.gd
- php80Extensions.gettext
- php80Extensions.gmp
- php80Extensions.iconv
- php80Extensions.imap
- php80Extensions.intl
- php80Extensions.ldap
- php80Extensions.mailparse
- php80Extensions.mbstring
- php80Extensions.memcached
- php80Extensions.mysqli
- php80Extensions.mysqlnd
- php80Extensions.opcache
- php80Extensions.openssl
- php80Extensions.pcntl
- php80Extensions.pdo
- php80Extensions.pdo_dblib
- php80Extensions.pdo_mysql
- php80Extensions.pdo_oci
- php80Extensions.pdo_odbc
- php80Extensions.pdo_pgsql
- php80Extensions.pdo_sqlite
- php80Extensions.pdo_sqlsrv
- php80Extensions.pgsql
- php80Extensions.posix
- php80Extensions.pspell
- php80Extensions.readline
- php80Extensions.redis
- php80Extensions.session
- php80Extensions.shmop
- php80Extensions.simplexml
- php80Extensions.snmp
- php80Extensions.soap
- php80Extensions.sockets
- php80Extensions.sodium
- php80Extensions.sqlite3
- php80Extensions.sysvmsg
- php80Extensions.sysvsem
- php80Extensions.sysvshm
- php80Extensions.tidy
- php80Extensions.tokenizer
- php80Extensions.xml
- php80Extensions.xmlreader
- php80Extensions.xmlwriter
- php80Extensions.xsl
- php80Extensions.zend_test
- php80Extensions.zip
- php80Extensions.zlib
- php80Packages.box
- php80Packages.composer
- php80Packages.composer1
- php80Packages.deployer
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- qcachegrind
- rss-bridge-cli
- wp-cli
- yle-dl

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:359:11:
```
    |
359 |           (fetchpatch {
    |           ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:122:7:
```
    |
122 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:430:11:
```
    |
430 |           (pkgs.writeText "zend_file_cache_config.patch" ''
    |           ^
```
- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/top-level/php-packages.nix:1:22:
```
  |
1 | { stdenv, lib, pkgs, fetchgit, phpPackage, autoconf, pkg-config, re2c
  |                      ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:103:7:
```
    |
103 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:240:7:
```
    |
240 |       installPhase = ''
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:327:11:
```
    |
327 |           (fetchpatch {
    |           ^
```
--------

Result of `nixpkgs-review pr 124231` at 2bffd5fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- pulseeffects-legacy
- pulseeffects-pw

  20 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php80
- qcachegrind
- unit
- wp-cli
- yle-dl

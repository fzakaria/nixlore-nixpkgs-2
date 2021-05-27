From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.buildPecl: Add checkPhase
Date: Thu, 27 May 2021 17:10:56 +0000
Message-ID: <124603.c849799591@nixpkgs.nixlore.dev>
In-Reply-To: <124603@nixpkgs.nixlore.dev>
References: <124603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124603#issuecomment-849799591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124603` at 3a66432f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  1 package skipped due to time constraints:

- libsForQt512.kcachegrind

  21 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind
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

--------

Result of `nixpkgs-review pr 124603` at 3a66432f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- php73Extensions.v8 <https://gist.github.com/0f6866ab48a272e2ac0e5e8f5fdede62>
- php73Extensions.v8js <https://gist.github.com/67098388d42904008f14278bfe5df6f5>
- php73Extensions.zmq <https://gist.github.com/0d24148659ca1878662ef88750d4dd34>
- php74Extensions.pcs <https://gist.github.com/1370fe69c0a08e4923db535652acd833>
- php74Extensions.pthreads <https://gist.github.com/7e19468f1268807f5fbf17a119b29e5f>
- php74Extensions.v8 <https://gist.github.com/b16a8b16452d06bc798cffbca4b24e68>
- php74Extensions.v8js <https://gist.github.com/ac0518de1611a23962d7b9019e8f28ef>
- php74Extensions.zmq <https://gist.github.com/3373f5088175f24fe0093b36dca3176f>
- php80Extensions.apcu_bc <https://gist.github.com/d89c59557ffe523395f5f8e53292a1fe>
- php80Extensions.couchbase <https://gist.github.com/3316bcbf0778b970b240964d7e2d8dc7>
- php80Extensions.pcs <https://gist.github.com/05e1e6ccec7ea6402cba61282505ab29>
- php80Extensions.php_excel <https://gist.github.com/fac6fe69c0314da2f00386305de5d2ab>
- php80Extensions.pthreads <https://gist.github.com/308852b93f4470043eda8af294b95220>
- php80Extensions.v8 <https://gist.github.com/b9a052ca3359dbd510229bb14df8e1c5>
- php80Extensions.v8js <https://gist.github.com/9da3212736aa20db2c13e70215a8a70d>
- php80Extensions.zmq <https://gist.github.com/cff0a3dbb94b00a28bea0e71992dc801>

  14 packages skipped due to time constraints:

- hhvm
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- lsp-plugins
- php73Extensions.swoole
- php74Extensions.pdlib
- php74Extensions.swoole
- php80Extensions.pdlib
- php80Extensions.swoole
- ...

  298 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php73Extensions.apcu
- php73Extensions.apcu_bc
- php73Extensions.ast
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
- php73Extensions.igbinary
- php73Extensions.imagick
- php73Extensions.imap
- php73Extensions.intl
- php73Extensions.json
- php73Extensions.ldap
- php73Extensions.mailparse
- php73Extensions.maxminddb
- php73Extensions.mbstring
- php73Extensions.memcached
- php73Extensions.mongodb
- php73Extensions.mysqli
- php73Extensions.mysqlnd
- php73Extensions.oci8
- php73Extensions.opcache
- php73Extensions.openssl
- php73Extensions.pcntl
- php73Extensions.pcov
- php73Extensions.pcs
- php73Extensions.pdlib
- php73Extensions.pdo
- php73Extensions.pdo_dblib
- php73Extensions.pdo_mysql
- php73Extensions.pdo_oci
- php73Extensions.pdo_odbc
- php73Extensions.pdo_pgsql
- php73Extensions.pdo_sqlite
- php73Extensions.pdo_sqlsrv
- php73Extensions.pgsql
- php73Extensions.php_excel
- php73Extensions.pinba
- php73Extensions.posix
- php73Extensions.protobuf
- php73Extensions.pspell
- php73Extensions.pthreads
- php73Extensions.rdkafka
- php73Extensions.readline
- php73Extensions.redis
- php73Extensions.session
- php73Extensions.shmop
- php73Extensions.simplexml
- php73Extensions.smbclient
- php73Extensions.snmp
- php73Extensions.soap
- php73Extensions.sockets
- php73Extensions.sodium
- php73Extensions.sqlite3
- php73Extensions.sqlsrv
- php73Extensions.sysvmsg
- php73Extensions.sysvsem
- php73Extensions.sysvshm
- php73Extensions.tidy
- php73Extensions.tokenizer
- php73Extensions.wddx
- php73Extensions.xdebug
- php73Extensions.xml
- php73Extensions.xmlreader
- php73Extensions.xmlrpc
- php73Extensions.xmlwriter
- php73Extensions.xsl
- php73Extensions.yaml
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
- php73Packages.phpmd
- php73Packages.phpstan
- php73Packages.psalm
- php73Packages.psysh
- php74Extensions.apcu
- php74Extensions.apcu_bc
- php74Extensions.ast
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
- php74Extensions.igbinary
- php74Extensions.imagick
- php74Extensions.imap
- php74Extensions.intl
- php74Extensions.json
- php74Extensions.ldap
- php74Extensions.mailparse
- php74Extensions.maxminddb
- php74Extensions.mbstring
- php74Extensions.memcached
- php74Extensions.mongodb
- php74Extensions.mysqli
- php74Extensions.mysqlnd
- php74Extensions.oci8
- php74Extensions.opcache
- php74Extensions.openssl
- php74Extensions.pcntl
- php74Extensions.pcov
- php74Extensions.pdo
- php74Extensions.pdo_dblib
- php74Extensions.pdo_mysql
- php74Extensions.pdo_oci
- php74Extensions.pdo_odbc
- php74Extensions.pdo_pgsql
- php74Extensions.pdo_sqlite
- php74Extensions.pdo_sqlsrv
- php74Extensions.pgsql
- php74Extensions.php_excel
- php74Extensions.pinba
- php74Extensions.posix
- php74Extensions.protobuf
- php74Extensions.pspell
- php74Extensions.rdkafka
- php74Extensions.readline
- php74Extensions.redis
- php74Extensions.session
- php74Extensions.shmop
- php74Extensions.simplexml
- php74Extensions.smbclient
- php74Extensions.snmp
- php74Extensions.soap
- php74Extensions.sockets
- php74Extensions.sodium
- php74Extensions.sqlite3
- php74Extensions.sqlsrv
- php74Extensions.sysvmsg
- php74Extensions.sysvsem
- php74Extensions.sysvshm
- php74Extensions.tidy
- php74Extensions.tokenizer
- php74Extensions.xdebug
- php74Extensions.xml
- php74Extensions.xmlreader
- php74Extensions.xmlrpc
- php74Extensions.xmlwriter
- php74Extensions.xsl
- php74Extensions.yaml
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
- php80Extensions.apcu
- php80Extensions.ast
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
- php80Extensions.igbinary
- php80Extensions.imagick
- php80Extensions.imap
- php80Extensions.intl
- php80Extensions.ldap
- php80Extensions.mailparse
- php80Extensions.maxminddb
- php80Extensions.mbstring
- php80Extensions.memcached
- php80Extensions.mongodb
- php80Extensions.mysqli
- php80Extensions.mysqlnd
- php80Extensions.oci8
- php80Extensions.opcache
- php80Extensions.openssl
- php80Extensions.pcntl
- php80Extensions.pcov
- php80Extensions.pdo
- php80Extensions.pdo_dblib
- php80Extensions.pdo_mysql
- php80Extensions.pdo_oci
- php80Extensions.pdo_odbc
- php80Extensions.pdo_pgsql
- php80Extensions.pdo_sqlite
- php80Extensions.pdo_sqlsrv
- php80Extensions.pgsql
- php80Extensions.pinba
- php80Extensions.posix
- php80Extensions.protobuf
- php80Extensions.pspell
- php80Extensions.rdkafka
- php80Extensions.readline
- php80Extensions.redis
- php80Extensions.session
- php80Extensions.shmop
- php80Extensions.simplexml
- php80Extensions.smbclient
- php80Extensions.snmp
- php80Extensions.soap
- php80Extensions.sockets
- php80Extensions.sodium
- php80Extensions.sqlite3
- php80Extensions.sqlsrv
- php80Extensions.sysvmsg
- php80Extensions.sysvsem
- php80Extensions.sysvshm
- php80Extensions.tidy
- php80Extensions.tokenizer
- php80Extensions.xdebug
- php80Extensions.xml
- php80Extensions.xmlreader
- php80Extensions.xmlwriter
- php80Extensions.xsl
- php80Extensions.yaml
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
- rss-bridge-cli
- wp-cli
- yle-dl

  11 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/build-support/build-pecl.nix:36:3:
```
   |
36 |   checkPhase = "NO_INTERACTON=yes make test";
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:187:7:
```
    |
187 |       meta.maintainers = lib.teams.php.members;
    |       ^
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:154:7:
```
    |
154 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:167:7:
```
    |
167 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/top-level/php-packages.nix:1:22:
```
  |
1 | { stdenv, lib, pkgs, fetchgit, phpPackage, autoconf, pkg-config, re2c
  |                      ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:327:11:
```
    |
327 |           (fetchpatch {
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:359:11:
```
    |
359 |           (fetchpatch {
    |           ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:240:7:
```
    |
240 |       installPhase = ''
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/php-packages.nix:103:7:
```
    |
103 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

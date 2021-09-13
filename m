From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: 8.0.8 -> 8.0.10
Date: Mon, 13 Sep 2021 11:42:44 +0000
Message-ID: <137627.c918109216@nixpkgs.nixlore.dev>
In-Reply-To: <137627@nixpkgs.nixlore.dev>
References: <137627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137627#issuecomment-918109216
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137627` at ab8017a2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- drush <https://gist.github.com/f141d6992c53c6ced0679aaccd386bdb>
- libsForQt512.kcachegrind <https://gist.github.com/86f276cc70424c50f8544c5bd96025d2>

  2 packages skipped due to time constraints:

- libsForQt514.kcachegrind
- unit

  13 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php80)
- bookstack
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- qcachegrind
- wp-cli
- yle-dl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137627` at ab8017a2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- drush <https://gist.github.com/799dc20f2992d4d79d05ef987084e6ac>
- hhvm <https://gist.github.com/8f30ff7096cb14541a574d5d3870d71c>
- php80Extensions.apcu_bc <https://gist.github.com/d27fca5430ce6476e855db950f38e2a2>
- php80Extensions.php_excel <https://gist.github.com/a1586dc1e481bc2019eb7d4756e57925>

  2 packages skipped due to time constraints:

- libsForQt512.kcachegrind
- libsForQt514.kcachegrind

  107 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php80)
- bookstack
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php80Extensions.apcu
- php80Extensions.ast
- php80Extensions.bcmath
- php80Extensions.bz2
- php80Extensions.calendar
- php80Extensions.couchbase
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
- php80Extensions.pdlib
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
- php80Extensions.snuffleupagus
- php80Extensions.soap
- php80Extensions.sockets
- php80Extensions.sodium
- php80Extensions.sqlite3
- php80Extensions.sqlsrv
- php80Extensions.swoole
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
- unit
- wp-cli
- yle-dl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

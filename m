From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] php74: 7.4.21 -> 7.4.23
Date: Mon, 13 Sep 2021 12:12:16 +0000
Message-ID: <137629.c918129671@nixpkgs.nixlore.dev>
In-Reply-To: <137629@nixpkgs.nixlore.dev>
References: <137629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137629#issuecomment-918129671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137629` at 72eba819 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  1 package skipped due to time constraints:

- libsForQt512.kcachegrind

  18 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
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
- qcachegrind
- unit
- wp-cli
- yle-dl

--------

Result of `nixpkgs-review pr 137629` at 72eba819 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hhvm <https://gist.github.com/60551b029e50933a6346565c3f37e884>
- php74Extensions.pcs <https://gist.github.com/7f727317c539119744a994dcab0b3c17>
- php74Extensions.pthreads <https://gist.github.com/764ffabc0d248188f683bdfe665ffc6f>
- php74Extensions.v8 <https://gist.github.com/9abca978c223d654295d6ebfa1f92029>
- php74Extensions.v8js <https://gist.github.com/b77a128301f44b958cdca1b15ec89f8b>
- php74Extensions.zmq <https://gist.github.com/0aa3e8d55ecccf690e01699350674df0>

  2 packages skipped due to time constraints:

- libsForQt512.kcachegrind
- unit

  116 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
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
- php74Extensions.pdlib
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
- php74Extensions.swoole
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
- pulseeffects-legacy
- pulseeffects-pw
- qcachegrind
- rss-bridge-cli
- wp-cli
- yle-dl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

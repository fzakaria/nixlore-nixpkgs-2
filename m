From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] backport: php74: 7.4.20 -> 7.4.21
Date: Fri, 02 Jul 2021 23:05:43 +0000
Message-ID: <129009.c873296037@nixpkgs.nixlore.dev>
In-Reply-To: <129009@nixpkgs.nixlore.dev>
References: <129009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129009#issuecomment-873296037
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129009` at a2d7df8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  17 packages failed to build:

- adminer <https://gist.github.com/350b9ad332e4f42c8bc1303cbc8bc981>
- php <https://gist.github.com/951647fdd441e931673a8fc4b8361530> (apacheHttpdPackages.php ,php74)
- arcanist <https://gist.github.com/3381232553a40731336684dc6ca3eaa9>
- bookstack <https://gist.github.com/c5baa8b0e3413550a68d93be28789c42>
- icingaweb2 <https://gist.github.com/7f38c5a8b9b3a8ec7adb1ea5f068ec1d>
- libsForQt5.kcachegrind <https://gist.github.com/751a09cbb1517d3e7a6454a3857f7d28> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/0250b942bc6a9ee00a6bc377b1a60e57>
- lsp-plugins <https://gist.github.com/4c5405ffdcee9ae5e5f72638dce96914>
- matomo <https://gist.github.com/3413cf9980887f5ed3d18ac0367f1ff5>
- matomo-beta <https://gist.github.com/7915921ed9f5929efd6531f0bcc6d9b2>
- nagios <https://gist.github.com/1719f6026bb5c0b8ee9ecb32c2e73384>
- nextcloud-news-updater <https://gist.github.com/49bb8c4a8d55216e94868107a9cb5c29>
- phoronix-test-suite <https://gist.github.com/5ed90875a15d10dc1804e223fb6dfb0c>
- qcachegrind <https://gist.github.com/c1d2553f49d420312c7ff15a25496eab>
- unit <https://gist.github.com/0a5ca21d86929a3b5d0ca44ea56f7457>
- wp-cli <https://gist.github.com/43730be35682bbd790a648d533052b20>
- yle-dl <https://gist.github.com/956131acddc50008451164b9298d3a15>

  1 package skipped due to time constraints:

- libsForQt512.kcachegrind

  1 package built successfully:

- engelsystem

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129009` at a2d7df8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hhvm <https://gist.github.com/45a0dd769c025f3956b0f25092c5eb1e>
- php74Extensions.pcs <https://gist.github.com/ca3ff7445c2d1dda261fb9b7504149bf>
- php74Extensions.pthreads <https://gist.github.com/1011a364d3acade17aa7570558ff6eac>
- php74Extensions.v8 <https://gist.github.com/8e10caf510a536866d94b4b31ab3d23f>
- php74Extensions.v8js <https://gist.github.com/ff6d349e7d708aed2a1dc3ba29ad28d6>
- php74Extensions.zmq <https://gist.github.com/fe3fb74d675061b1ca9d5f68ff887ad6>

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

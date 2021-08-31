From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: add patch for CVE-2021-35940
Date: Tue, 31 Aug 2021 08:39:51 +0000
Message-ID: <136194.c909027240@nixpkgs.nixlore.dev>
In-Reply-To: <136194@nixpkgs.nixlore.dev>
References: <136194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136194#issuecomment-909027240
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136194` at c6c39b59 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- easyeffects
- pulseeffects-legacy

  1 package failed to build:

- drush <https://gist.github.com/ad08e60a3e2b4d01531a4afb0acd5268>

  18 packages skipped due to time constraints:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- git-doc
- gitFull
- gitSVN
- gnome.gnome-control-center (gnome.gnome_control_center)
- haxe_3_2
- haxe_3_4
- hydra-unstable
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt512.kcachegrind
- ...

  72 packages built successfully:

- adminer
- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- php (apacheHttpdPackages.php ,php80)
- apr
- aprutil
- arcanist
- bookstack
- cabal2nix
- dep2nix
- engelsystem
- gnome.gnome-user-share
- haskellPackages.cabal2nix-unstable
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- icingaweb2
- log4cxx
- mate.mate-user-share
- matomo
- matomo-beta
- modsecurity_standalone
- nagios
- neko
- nextcloud-news-updater
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- perl532Packages.GoferTransporthttp
- perl532Packages.libapreq2
- perl532Packages.mod_perl2
- perl534Packages.GoferTransporthttp
- perl534Packages.SVNSimple
- perl534Packages.libapreq2
- perl534Packages.mod_perl2
- phoronix-test-suite
- php74
- python38Packages.pysvn
- python38Packages.ydiff
- python39Packages.pysvn
- ydiff (python39Packages.ydiff)
- rabbitvcs
- serf
- subversion
- subversionClient
- svn-all-fast-export
- svnfs
- tomcat-native
- tomcat_connectors
- vcstool
- wp-cli
- xsecurelock
- yle-dl
- zkfuse

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/apr/default.nix:20:40:
```
   |
20 |   ] ++ lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];
   |                                        ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136194` at c6c39b59 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- drush <https://gist.github.com/3cd57c8a032912df8da21ed45296d46e>
- php80Extensions.apcu_bc <https://gist.github.com/bb7e788b18fe52ea9795ea05fd9c288b>
- php80Extensions.php_excel <https://gist.github.com/b57d4e4ca2e9cc1ef7d4bdfffdbba711>

  38 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- easyeffects
- git-doc
- gitFull
- gitSVN
- gnome.gnome-control-center (gnome.gnome_control_center)
- haskellPackages.cabal2nix-unstable
- haxe_4_0
- haxe_4_1
- ...

  246 packages built successfully:

- adminer
- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- php (apacheHttpdPackages.php ,php80)
- apr
- aprutil
- arcanist
- bookstack
- cabal2nix
- dep2nix
- engelsystem
- gnome.gnome-user-share
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_3_2
- haxe_3_4
- icingaweb2
- matomo
- matomo-beta
- neko
- nextcloud-news-updater
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- perl532Packages.GoferTransporthttp
- perl532Packages.mod_perl2
- perl534Packages.GoferTransporthttp
- perl534Packages.SVNSimple
- perl534Packages.mod_perl2
- phoronix-test-suite
- php74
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
- php74Extensions.snuffleupagus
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
- php74Packages.deployer
- php74Packages.php-cs-fixer
- php74Packages.php-parallel-lint
- php74Packages.phpcbf
- php74Packages.phpcs
- php74Packages.phpmd
- php74Packages.phpstan
- php74Packages.psalm
- php74Packages.psysh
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
- php80Extensions.snuffleupagus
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
- php80Packages.deployer
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- python38Packages.ydiff
- python39Packages.pysvn
- ydiff (python39Packages.ydiff)
- rabbitvcs
- rss-bridge-cli
- serf
- subversion
- subversionClient
- svn-all-fast-export
- svnfs
- tomcat-native
- tomcat_connectors
- vcstool
- wp-cli
- xsecurelock
- yle-dl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/apr/default.nix:20:40:
```
   |
20 |   ] ++ lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];
   |                                        ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

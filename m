From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openldap: 2.4.57 -> 2.4.58, addressing CVE-2021-27212
Date: Sun, 04 Apr 2021 13:33:32 +0000
Message-ID: <118457.c813034052@nixpkgs.nixlore.dev>
In-Reply-To: <118457@nixpkgs.nixlore.dev>
References: <118457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118457#issuecomment-813034052
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118457` at c3365080 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  55 packages marked as broken and skipped:

- apostrophe
- bareos
- bookworm
- gimpPlugins.ufraw
- gnome3.gnome-boxes
- haxe
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- ...

  1094 packages skipped due to time constraints:

- _389-ds-base
- adapta-gtk-theme
- adminer
- aerc
- afew
- almanah
- alot (python38Packages.alot)
- alpine
- apacheHttpd (apacheHttpd_2_4)
- appimagekit
- ...

  38 packages built successfully:

- aprutil
- dhcp
- enum4linux
- geoclue2
- git-secret (gitAndTools.git-secret)
- gitAndTools.gitRemoteGcrypt (gitAndTools.git-remote-gcrypt)
- gitRepo
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnupg (gnupg22)
- gnupg1 (gnupg1compat)
- gpgme
- libsForQt5.frameworkintegration (kdeFrameworks.frameworkintegration ,libsForQt515.frameworkintegration)
- libsForQt5.kactivities (kdeFrameworks.kactivities ,libsForQt515.kactivities)
- libsForQt5.kcmutils (kdeFrameworks.kcmutils ,libsForQt515.kcmutils)
- libsForQt5.kdeclarative (kdeFrameworks.kdeclarative ,libsForQt515.kdeclarative)
- libsForQt5.kded (kdeFrameworks.kded ,libsForQt515.kded)
- libsForQt5.kdesignerplugin (kdeFrameworks.kdesignerplugin ,libsForQt515.kdesignerplugin)
- libsForQt5.kinit (kdeFrameworks.kinit ,libsForQt515.kinit)
- libsForQt5.kio (kdeFrameworks.kio ,libsForQt515.kio)
- libsForQt5.knewstuff (kdeFrameworks.knewstuff ,libsForQt515.knewstuff)
- libsForQt5.knotifyconfig (kdeFrameworks.knotifyconfig ,libsForQt515.knotifyconfig)
- libsForQt5.kparts (kdeFrameworks.kparts ,libsForQt515.kparts)
- libsForQt5.kwallet (kdeFrameworks.kwallet ,libsForQt515.kwallet)
- libsForQt5.plasma-framework (kdeFrameworks.plasma-framework ,libsForQt515.plasma-framework)
- keychain
- libblockdev
- libproxy
- plasma5.breeze-qt5 (libsForQt5.breeze-qt5)
- libsForQt5.qgpgme (libsForQt515.qgpgme)
- libsForQt514.kwallet
- libsForQt514.qgpgme
- networkmanager
- openldap
- pass
- pipework
- serf
- volume_key
- yadm

--------

Result of `nixpkgs-review pr 118457` at c3365080 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  63 packages marked as broken and skipped:

- bareos
- gimpPlugins.exposureBlend
- gimpPlugins.focusblur
- gimpPlugins.texturize
- gimpPlugins.ufraw
- hash-slinger
- hhvm
- k9copy
- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- ...

  1360 packages skipped due to time constraints:

- Sylk
- _389-ds-base
- adapta-gtk-theme
- adminer
- adtool
- aerc
- afew
- almanah
- alot (python38Packages.alot)
- alpine
- ...

  83 packages built successfully:

- apacheHttpd (apacheHttpd_2_4)
- aprutil
- dhcp
- enum4linux
- geoclue2
- git-secret (gitAndTools.git-secret)
- gitAndTools.gitRemoteGcrypt (gitAndTools.git-remote-gcrypt)
- gitRepo
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnupg (gnupg22)
- gnupg1 (gnupg1compat)
- gpgme
- libsForQt5.frameworkintegration (kdeFrameworks.frameworkintegration ,libsForQt515.frameworkintegration)
- libsForQt5.kactivities (kdeFrameworks.kactivities ,libsForQt515.kactivities)
- libsForQt5.kcmutils (kdeFrameworks.kcmutils ,libsForQt515.kcmutils)
- libsForQt5.kdeclarative (kdeFrameworks.kdeclarative ,libsForQt515.kdeclarative)
- libsForQt5.kdesignerplugin (kdeFrameworks.kdesignerplugin ,libsForQt515.kdesignerplugin)
- libsForQt5.kio (kdeFrameworks.kio ,libsForQt515.kio)
- libsForQt5.knewstuff (kdeFrameworks.knewstuff ,libsForQt515.knewstuff)
- libsForQt5.knotifyconfig (kdeFrameworks.knotifyconfig ,libsForQt515.knotifyconfig)
- libsForQt5.kparts (kdeFrameworks.kparts ,libsForQt515.kparts)
- libsForQt5.kwallet (kdeFrameworks.kwallet ,libsForQt515.kwallet)
- keychain
- libproxy
- libsForQt5.qgpgme (libsForQt515.qgpgme)
- libsForQt514.kwallet
- libsForQt514.qgpgme
- networkmanager
- openldap
- pass
- php73Extensions.exif
- php73Extensions.gd
- php73Extensions.gettext
- php73Extensions.ldap
- php73Extensions.pcntl
- php73Extensions.pdo
- php73Extensions.pdo_odbc
- php73Extensions.sockets
- php73Extensions.sodium
- php73Extensions.tokenizer
- php73Extensions.xmlwriter
- php73Extensions.zip
- phpExtensions.bcmath (php74Extensions.bcmath)
- phpExtensions.calendar (php74Extensions.calendar)
- phpExtensions.ctype (php74Extensions.ctype)
- phpExtensions.curl (php74Extensions.curl)
- phpExtensions.dom (php74Extensions.dom)
- phpExtensions.exif (php74Extensions.exif)
- phpExtensions.filter (php74Extensions.filter)
- phpExtensions.ftp (php74Extensions.ftp)
- phpExtensions.gd (php74Extensions.gd)
- phpExtensions.gettext (php74Extensions.gettext)
- phpExtensions.gmp (php74Extensions.gmp)
- phpExtensions.iconv (php74Extensions.iconv)
- phpExtensions.imap (php74Extensions.imap)
- phpExtensions.json (php74Extensions.json)
- phpExtensions.ldap (php74Extensions.ldap)
- phpExtensions.mysqli (php74Extensions.mysqli)
- phpExtensions.mysqlnd (php74Extensions.mysqlnd)
- phpExtensions.openssl (php74Extensions.openssl)
- phpExtensions.pcntl (php74Extensions.pcntl)
- phpExtensions.pdo (php74Extensions.pdo)
- phpExtensions.pdo_mysql (php74Extensions.pdo_mysql)
- phpExtensions.pdo_odbc (php74Extensions.pdo_odbc)
- phpExtensions.pdo_pgsql (php74Extensions.pdo_pgsql)
- phpExtensions.pdo_sqlite (php74Extensions.pdo_sqlite)
- phpExtensions.pgsql (php74Extensions.pgsql)
- phpExtensions.posix (php74Extensions.posix)
- phpExtensions.readline (php74Extensions.readline)
- phpExtensions.session (php74Extensions.session)
- phpExtensions.simplexml (php74Extensions.simplexml)
- phpExtensions.soap (php74Extensions.soap)
- phpExtensions.sockets (php74Extensions.sockets)
- phpExtensions.sqlite3 (php74Extensions.sqlite3)
- phpExtensions.tokenizer (php74Extensions.tokenizer)
- phpExtensions.xmlreader (php74Extensions.xmlreader)
- phpExtensions.xmlwriter (php74Extensions.xmlwriter)
- phpExtensions.zip (php74Extensions.zip)
- phpExtensions.zlib (php74Extensions.zlib)
- pipework
- serf
- volume_key
- yadm

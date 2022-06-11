From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Sat, 11 Jun 2022 09:17:39 +0000
Message-ID: <171859.c1152887589@nixpkgs.nixlore.dev>
In-Reply-To: <171859@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#issuecomment-1152887589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 171859` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  77 packages marked as broken and skipped:

- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-calendar-tools
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-mime
- libsForQt512.akonadi-notes
- libsForQt512.akonadi-search
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- libsForQt512.kalendar
- libsForQt512.kdepim-addons
- libsForQt512.kdepim-runtime
- libsForQt512.kgpg
- libsForQt512.kmail
- libsForQt512.kmail-account-wizard
- libsForQt512.kmailtransport
- libsForQt512.knotes
- libsForQt512.kontact
- libsForQt512.korganizer
- libsForQt512.libgravatar
- libsForQt512.libkdepim
- libsForQt512.libksieve
- libsForQt512.mailcommon
- libsForQt512.mailimporter
- libsForQt512.mbox-importer
- libsForQt512.messagelib
- libsForQt512.pim-data-exporter
- libsForQt512.pim-sieve-editor
- libsForQt512.pimcommon
- libsForQt512.zanshin
- libsForQt514.akonadi
- libsForQt514.akonadi-calendar
- libsForQt514.akonadi-calendar-tools
- libsForQt514.akonadi-contacts
- libsForQt514.akonadi-import-wizard
- libsForQt514.akonadi-mime
- libsForQt514.akonadi-notes
- libsForQt514.akonadi-search
- libsForQt514.akonadiconsole
- libsForQt514.akregator
- libsForQt514.calendarsupport
- libsForQt514.eventviews
- libsForQt514.incidenceeditor
- libsForQt514.kaddressbook
- libsForQt514.kalarm
- libsForQt514.kalendar
- libsForQt514.kdepim-addons
- libsForQt514.kdepim-runtime
- libsForQt514.kgpg
- libsForQt514.kmail
- libsForQt514.kmail-account-wizard
- libsForQt514.kmailtransport
- libsForQt514.knotes
- libsForQt514.kontact
- libsForQt514.korganizer
- libsForQt514.libgravatar
- libsForQt514.libkdepim
- libsForQt514.libksieve
- libsForQt514.mailcommon
- libsForQt514.mailimporter
- libsForQt514.mbox-importer
- libsForQt514.messagelib
- libsForQt514.pim-data-exporter
- libsForQt514.pim-sieve-editor
- libsForQt514.pimcommon
- libsForQt514.zanshin
- python310Packages.optuna
- python310Packages.rl-coach
- python39Packages.optuna
- python39Packages.rl-coach
- unixODBCDrivers.mysql

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- snabb

  163 packages built:

- acme-sh
- adoptopenjdk-icedtea-web
- autofs5
- automysqlbackup
- bashSnippets
- bind
- bitcoin-abc
- bitcoind-abc
- blender
- blueberry
- calligra
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xreader
- cinnamon.xviewer
- clickhouse
- collectd
- dgraph
- diesel-cli
- dig (dnsutils)
- digikam
- dragonflydb
- dwm-status
- firefox-esr-unwrapped (firefox-esr-91-unwrapped ,firefoxPackages.firefox-esr-91)
- xulrunner (firefox-unwrapped)
- gnome.gnome-nettool
- gpt2tc
- host
- hypnotix
- inxi
- jemalloc
- kmymoney
- kotatogram-desktop
- kotatogram-desktop-with-webkit
- lean2
- libceph
- librewolf-unwrapped
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- libsForQt5.akonadi-notes (libsForQt515.akonadi-notes ,plasma5Packages.akonadi-notes)
- libsForQt5.akonadi-search (libsForQt515.akonadi-search ,plasma5Packages.akonadi-search)
- libsForQt5.akonadiconsole (libsForQt515.akonadiconsole ,plasma5Packages.akonadiconsole)
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kaddressbook (libsForQt515.kaddressbook ,plasma5Packages.kaddressbook)
- libsForQt5.kalarm (libsForQt515.kalarm ,plasma5Packages.kalarm)
- libsForQt5.kalendar (libsForQt515.kalendar ,plasma5Packages.kalendar)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (libsForQt515.kdepim-runtime ,plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (libsForQt515.kgpg ,plasma5Packages.kgpg)
- libsForQt5.kmail (libsForQt515.kmail ,plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.knotes (libsForQt515.knotes ,plasma5Packages.knotes)
- libsForQt5.kontact (libsForQt515.kontact ,plasma5Packages.kontact)
- libsForQt5.korganizer (libsForQt515.korganizer ,plasma5Packages.korganizer)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libksieve (libsForQt515.libksieve ,plasma5Packages.libksieve)
- libsForQt5.mailcommon (libsForQt515.mailcommon ,plasma5Packages.mailcommon)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.mbox-importer (libsForQt515.mbox-importer ,plasma5Packages.mbox-importer)
- libsForQt5.messagelib (libsForQt515.messagelib ,plasma5Packages.messagelib)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (libsForQt515.pim-sieve-editor ,plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- libsForQt5.zanshin (libsForQt515.zanshin ,plasma5Packages.zanshin)
- libtensorflow
- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- lwan
- mariadb (mariadb_106)
- mariadb_104
- mariadb_105
- mariadb_107
- mariadb_108
- monitoring-plugins
- nfs-ganesha
- nmapsi4
- openvdb
- oven-media-engine
- perl532Packages.MySQLDiff
- perl534Packages.MySQLDiff
- prometheus-varnish-exporter
- proxysql
- prusa-slicer
- python310Packages.baselines
- python310Packages.bpycv
- python310Packages.dm-haiku
- python310Packages.edward
- python310Packages.gpt-2-simple
- python310Packages.mask-rcnn
- python310Packages.pot
- python310Packages.scikit-tda
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tflearn
- python310Packages.umap-learn
- python310Packages.xapp
- python39Packages.baselines
- python39Packages.bpycv
- python39Packages.dm-haiku
- python39Packages.edward
- python39Packages.elegy
- python39Packages.flax
- python39Packages.gpt-2-simple
- python39Packages.mask-rcnn
- python39Packages.optax
- python39Packages.pot
- python39Packages.scikit-tda
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflowWithoutCuda)
- python39Packages.tensorflow-datasets
- python39Packages.tensorflow-probability
- python39Packages.tensorflowWithCuda
- python39Packages.tflearn
- python39Packages.treex
- python39Packages.umap-learn
- python39Packages.xapp
- qemu_full
- rethinkdb
- rspamd
- rsyslog
- sambaFull (samba4Full)
- shmig
- slimerjs
- sogo
- sope
- sssd
- sticky
- super-slicer (super-slicer-latest)
- tdesktop
- tengine
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- testssl
- thunderbird-unwrapped (thunderbirdPackages.thunderbird)
- trojita
- tts
- twa
- varnish (varnish71)
- varnish60
- xed-editor
- xplayer
- zoneminder

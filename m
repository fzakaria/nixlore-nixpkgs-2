From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] polkit: Fixes a local privilege escalation using polkit_system_bus_name_get_creds_sync()
Date: Fri, 04 Jun 2021 00:35:29 +0000
Message-ID: <125578.c854272409@nixpkgs.nixlore.dev>
In-Reply-To: <125578@nixpkgs.nixlore.dev>
References: <125578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125578#issuecomment-854272409
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125578` at c852c515 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- betaflight-configurator
- bless
- bomi
- bookworm
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- gnome3.gnome-boxes
- haskellPackages.sbv
- isabelle
- jboss
- k9copy
- nixui
- obs-linuxbrowser
- opentsdb
- pig
- polymake
- processing
- python27Packages.foundationdb51
- python27Packages.foundationdb52
- python27Packages.foundationdb60
- python27Packages.foundationdb61
- python37Packages.foundationdb51
- python37Packages.foundationdb52
- python37Packages.foundationdb60
- python37Packages.foundationdb61
- python37Packages.optuna
- python37Packages.slither-analyzer
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.slither-analyzer
- slither-analyzer
- solc
- spark
- spring
- springLobby
- teleprompter
- tlaps

  1 package failed to build:

- airtame <https://gist.github.com/178f73c1475afa028a11a69783947d45>

  1335 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alarm-clock-applet
- alchemy
- alda
- aldor
- alloy (alloy5)
- ...

  49 packages built successfully:

- accountsservice
- electron (electron_11)
- electron_7
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome2.GConf
- libsForQt5.kactivities (kdeFrameworks.kactivities ,libsForQt515.kactivities)
- libsForQt5.kauth (kdeFrameworks.kauth ,libsForQt515.kauth)
- libsForQt5.kbookmarks (kdeFrameworks.kbookmarks ,libsForQt515.kbookmarks)
- libsForQt5.kconfigwidgets (kdeFrameworks.kconfigwidgets ,libsForQt515.kconfigwidgets)
- libsForQt5.kdeclarative (kdeFrameworks.kdeclarative ,libsForQt515.kdeclarative)
- libsForQt5.kdesignerplugin (kdeFrameworks.kdesignerplugin ,libsForQt515.kdesignerplugin)
- libsForQt5.kiconthemes (kdeFrameworks.kiconthemes ,libsForQt515.kiconthemes)
- libsForQt5.kio (kdeFrameworks.kio ,libsForQt515.kio)
- libsForQt5.kparts (kdeFrameworks.kparts ,libsForQt515.kparts)
- libsForQt5.ktextwidgets (kdeFrameworks.ktextwidgets ,libsForQt515.ktextwidgets)
- libsForQt5.kwallet (kdeFrameworks.kwallet ,libsForQt515.kwallet)
- libsForQt5.kxmlgui (kdeFrameworks.kxmlgui ,libsForQt515.kxmlgui)
- libproxy
- libsForQt5.polkit-qt (libsForQt515.polkit-qt)
- libsForQt512.kauth
- libsForQt512.kbookmarks
- libsForQt512.kconfigwidgets
- libsForQt512.kiconthemes
- libsForQt512.ktextwidgets
- libsForQt512.kwallet
- libsForQt512.kxmlgui
- libsForQt512.polkit-qt
- libsForQt514.frameworkintegration
- libsForQt514.kactivities
- libsForQt514.kauth
- libsForQt514.kbookmarks
- libsForQt514.kcmutils
- libsForQt514.kconfigwidgets
- libsForQt514.kdeclarative
- libsForQt514.kdesignerplugin
- libsForQt514.kiconthemes
- libsForQt514.kio
- libsForQt514.knewstuff
- libsForQt514.ktextwidgets
- libsForQt514.kwallet
- libsForQt514.kxmlgui
- libsForQt514.polkit-qt
- modemmanager
- networkmanager
- networkmanager_dmenu
- pantheon.elementary-default-settings
- polkit
- python38Packages.xapp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125578` at c852c515 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- bomi
- brackets
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- gnash
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hyper-haskell
- jboss
- k9copy
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- opentsdb
- pig
- rambox-pro
- spark
- staruml
- teleprompter

  2 packages failed to build:

- airtame <https://gist.github.com/f8acc519e791a4537da807a4544002da>
- termius <https://gist.github.com/c692525c151cc335827bb952086bf38a>

  1577 packages skipped due to time constraints:

- DisnixWebService
- R
- Sylk
- _1password-gui
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alarm-clock-applet
- alchemy
- alda
- ...

  57 packages built successfully:

- accountsservice
- azuredatastudio
- chromedriver
- electron (electron_11)
- electron_7
- electron_9
- encryptr
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome2.GConf
- gnome2.gnome_vfs
- gnome2.libgnome
- libsForQt5.kactivities (kdeFrameworks.kactivities ,libsForQt515.kactivities)
- libsForQt5.kauth (kdeFrameworks.kauth ,libsForQt515.kauth)
- libsForQt5.kbookmarks (kdeFrameworks.kbookmarks ,libsForQt515.kbookmarks)
- libsForQt5.kconfigwidgets (kdeFrameworks.kconfigwidgets ,libsForQt515.kconfigwidgets)
- libsForQt5.kdeclarative (kdeFrameworks.kdeclarative ,libsForQt515.kdeclarative)
- libsForQt5.kded (kdeFrameworks.kded ,libsForQt515.kded)
- libsForQt5.kdesignerplugin (kdeFrameworks.kdesignerplugin ,libsForQt515.kdesignerplugin)
- libsForQt5.kiconthemes (kdeFrameworks.kiconthemes ,libsForQt515.kiconthemes)
- libsForQt5.kinit (kdeFrameworks.kinit ,libsForQt515.kinit)
- libsForQt5.kio (kdeFrameworks.kio ,libsForQt515.kio)
- libsForQt5.knewstuff (kdeFrameworks.knewstuff ,libsForQt515.knewstuff)
- libsForQt5.kparts (kdeFrameworks.kparts ,libsForQt515.kparts)
- libsForQt5.ktextwidgets (kdeFrameworks.ktextwidgets ,libsForQt515.ktextwidgets)
- libsForQt5.kwallet (kdeFrameworks.kwallet ,libsForQt515.kwallet)
- libsForQt5.kxmlgui (kdeFrameworks.kxmlgui ,libsForQt515.kxmlgui)
- libsForQt5.plasma-framework (kdeFrameworks.plasma-framework ,libsForQt515.plasma-framework)
- libproxy
- libsForQt5.polkit-qt (libsForQt515.polkit-qt)
- libsForQt512.kauth
- libsForQt512.kbookmarks
- libsForQt512.kconfigwidgets
- libsForQt512.kiconthemes
- libsForQt512.ktextwidgets
- libsForQt512.kwallet
- libsForQt512.kxmlgui
- libsForQt512.polkit-qt
- libsForQt514.kauth
- libsForQt514.kbookmarks
- libsForQt514.kconfigwidgets
- libsForQt514.kiconthemes
- libsForQt514.ktextwidgets
- libsForQt514.kwallet
- libsForQt514.kxmlgui
- libsForQt514.polkit-qt
- modemmanager
- networkmanager
- networkmanager_dmenu
- pantheon.elementary-default-settings
- polkit
- python38Packages.xapp
- skypeforlinux
- sweep-visualizer
- teams
- vivaldi
- vscode

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

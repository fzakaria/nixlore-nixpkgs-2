From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] aspell: fix buffer overflow in objstack
Date: Thu, 29 Jul 2021 17:13:57 +0000
Message-ID: <131926.c889319645@nixpkgs.nixlore.dev>
In-Reply-To: <131926@nixpkgs.nixlore.dev>
References: <131926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131926#issuecomment-889319645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131926` at abc2a76c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.sonnet <https://gist.github.com/a81dfe53b481d72529dbfc56e4b01aa6>

  1059 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- ajour
- almanah
- amarok (amarok-kf5)
- angelfish
- apostrophe
- appindicator-sharp
- arc-theme
- areca
- ...

  135 packages built successfully:

- aspell
- aspellDicts.af
- aspellDicts.am
- aspellDicts.ar
- aspellDicts.ast
- aspellDicts.az
- aspellDicts.bg
- aspellDicts.bn
- aspellDicts.br
- aspellDicts.ca
- aspellDicts.cs
- aspellDicts.csb
- aspellDicts.cy
- aspellDicts.da
- aspellDicts.de
- aspellDicts.de-alt
- aspellDicts.el
- aspellDicts.en
- aspellDicts.en-computers
- aspellDicts.en-science
- aspellDicts.eo
- aspellDicts.es
- aspellDicts.et
- aspellDicts.fa
- aspellDicts.fi
- aspellDicts.fo
- aspellDicts.fr
- aspellDicts.fy
- aspellDicts.ga
- aspellDicts.gd
- aspellDicts.gl
- aspellDicts.gu
- aspellDicts.gv
- aspellDicts.he
- aspellDicts.hi
- aspellDicts.hil
- aspellDicts.hr
- aspellDicts.hsb
- aspellDicts.hu
- aspellDicts.hus
- aspellDicts.hy
- aspellDicts.ia
- aspellDicts.id
- aspellDicts.is
- aspellDicts.it
- aspellDicts.kn
- aspellDicts.ku
- aspellDicts.ky
- aspellDicts.la
- aspellDicts.lt
- aspellDicts.lv
- aspellDicts.mg
- aspellDicts.mi
- aspellDicts.mk
- aspellDicts.ml
- aspellDicts.mr
- aspellDicts.ms
- aspellDicts.mt
- aspellDicts.nb
- aspellDicts.nds
- aspellDicts.nl
- aspellDicts.nn
- aspellDicts.ny
- aspellDicts.or
- aspellDicts.pa
- aspellDicts.pl
- aspellDicts.pt_BR
- aspellDicts.pt_PT
- aspellDicts.qu
- aspellDicts.ru
- aspellDicts.rw
- aspellDicts.sc
- aspellDicts.sk
- aspellDicts.sr
- aspellDicts.sv
- aspellDicts.sw
- aspellDicts.ta
- aspellDicts.te
- aspellDicts.tet
- aspellDicts.tk
- aspellDicts.tl
- aspellDicts.tn
- aspellDicts.tr
- aspellDicts.uk
- aspellDicts.uz
- aspellDicts.vi
- aspellDicts.wa
- aspellDicts.yi
- aspellDicts.zu
- enchant (enchant2)
- enchant1
- gspell (gnome.gspell)
- gtkspell2
- gtkspell3
- libsForQt5.frameworkintegration (libsForQt515.frameworkintegration ,plasma5Packages.frameworkintegration)
- libsForQt5.grantleetheme (libsForQt515.grantleetheme ,plasma5Packages.grantleetheme)
- libsForQt5.kaccounts-integration (libsForQt515.kaccounts-integration ,plasma5Packages.kaccounts-integration)
- libsForQt5.kactivities (libsForQt515.kactivities ,plasma5Packages.kactivities)
- libsForQt5.kactivities-stats (libsForQt515.kactivities-stats ,plasma5Packages.kactivities-stats)
- libsForQt5.kbookmarks (libsForQt515.kbookmarks ,plasma5Packages.kbookmarks)
- libsForQt5.kcmutils (libsForQt515.kcmutils ,plasma5Packages.kcmutils)
- libsForQt5.kdeclarative (libsForQt515.kdeclarative ,plasma5Packages.kdeclarative)
- libsForQt5.kded (libsForQt515.kded ,plasma5Packages.kded)
- libsForQt5.kdesignerplugin (libsForQt515.kdesignerplugin ,plasma5Packages.kdesignerplugin)
- libsForQt5.kinit (libsForQt515.kinit ,plasma5Packages.kinit)
- libsForQt5.kio (libsForQt515.kio ,plasma5Packages.kio)
- libsForQt5.knewstuff (libsForQt515.knewstuff ,plasma5Packages.knewstuff)
- libsForQt5.knotifyconfig (libsForQt515.knotifyconfig ,plasma5Packages.knotifyconfig)
- libsForQt5.kontactinterface (libsForQt515.kontactinterface ,plasma5Packages.kontactinterface)
- libsForQt5.kparts (libsForQt515.kparts ,plasma5Packages.kparts)
- libsForQt5.krunner (libsForQt515.krunner ,plasma5Packages.krunner)
- libsForQt5.ksmtp (libsForQt515.ksmtp ,plasma5Packages.ksmtp)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kxmlgui (libsForQt515.kxmlgui ,plasma5Packages.kxmlgui)
- libsForQt5.kxmlrpcclient (libsForQt515.kxmlrpcclient ,plasma5Packages.kxmlrpcclient)
- libsForQt5.plasma-framework (libsForQt515.plasma-framework ,plasma5Packages.plasma-framework)
- libsForQt5.sonnet (libsForQt515.sonnet ,plasma5Packages.sonnet)
- libsForQt514.frameworkintegration
- libsForQt514.kactivities
- libsForQt514.kbookmarks
- libsForQt514.kcmutils
- libsForQt514.kdeclarative
- libsForQt514.kdesignerplugin
- libsForQt514.kio
- libsForQt514.knewstuff
- libsForQt514.knotifyconfig
- libsForQt514.kparts
- libsForQt514.ktextwidgets
- libsForQt514.kxmlgui
- libsForQt514.kxmlrpcclient
- libsForQt514.sonnet
- python38Packages.aspell-python
- python38Packages.pyenchant
- python39Packages.aspell-python
- python39Packages.pyenchant

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/aspell/default.nix:62:5:
```
   |
62 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131926` at abc2a76c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- bless
- poedit
- spring
- springLobby

  1 package failed to build:

- libsForQt512.sonnet <https://gist.github.com/20a4f02f652d6d71c476979f3914a0dd>

  961 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- ajour
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- aspellDicts.ar
- ...

  135 packages built successfully:

- aspell
- aspellDicts.af
- aspellDicts.am
- aspellDicts.ast
- aspellDicts.az
- aspellDicts.bg
- aspellDicts.bn
- aspellDicts.br
- aspellDicts.ca
- aspellDicts.cs
- aspellDicts.csb
- aspellDicts.cy
- aspellDicts.da
- aspellDicts.de
- aspellDicts.de-alt
- aspellDicts.el
- aspellDicts.en
- aspellDicts.en-computers
- aspellDicts.en-science
- aspellDicts.eo
- aspellDicts.es
- aspellDicts.et
- aspellDicts.fa
- aspellDicts.fi
- aspellDicts.fo
- aspellDicts.fr
- aspellDicts.fy
- aspellDicts.ga
- aspellDicts.gd
- aspellDicts.gl
- aspellDicts.gu
- aspellDicts.gv
- aspellDicts.he
- aspellDicts.hi
- aspellDicts.hil
- aspellDicts.hr
- aspellDicts.hsb
- aspellDicts.hu
- aspellDicts.hus
- aspellDicts.hy
- aspellDicts.ia
- aspellDicts.id
- aspellDicts.is
- aspellDicts.it
- aspellDicts.kn
- aspellDicts.ku
- aspellDicts.ky
- aspellDicts.la
- aspellDicts.lt
- aspellDicts.lv
- aspellDicts.mg
- aspellDicts.mi
- aspellDicts.mk
- aspellDicts.ml
- aspellDicts.mn
- aspellDicts.mr
- aspellDicts.ms
- aspellDicts.mt
- aspellDicts.nb
- aspellDicts.nds
- aspellDicts.nl
- aspellDicts.nn
- aspellDicts.ny
- aspellDicts.or
- aspellDicts.pa
- aspellDicts.pl
- aspellDicts.pt_BR
- aspellDicts.pt_PT
- aspellDicts.qu
- aspellDicts.ru
- aspellDicts.rw
- aspellDicts.sc
- aspellDicts.sk
- aspellDicts.sr
- aspellDicts.sv
- aspellDicts.sw
- aspellDicts.ta
- aspellDicts.te
- aspellDicts.tet
- aspellDicts.tk
- aspellDicts.tl
- aspellDicts.tn
- aspellDicts.tr
- aspellDicts.uk
- aspellDicts.uz
- aspellDicts.vi
- aspellDicts.wa
- aspellDicts.yi
- aspellDicts.zu
- enchant (enchant2)
- enchant1
- gspell (gnome.gspell)
- gtkspell2
- gtkspell3
- libsForQt5.frameworkintegration (libsForQt515.frameworkintegration ,plasma5Packages.frameworkintegration)
- libsForQt5.grantleetheme (libsForQt515.grantleetheme ,plasma5Packages.grantleetheme)
- libsForQt5.kaccounts-integration (libsForQt515.kaccounts-integration ,plasma5Packages.kaccounts-integration)
- libsForQt5.kactivities (libsForQt515.kactivities ,plasma5Packages.kactivities)
- libsForQt5.kactivities-stats (libsForQt515.kactivities-stats ,plasma5Packages.kactivities-stats)
- libsForQt5.kbookmarks (libsForQt515.kbookmarks ,plasma5Packages.kbookmarks)
- libsForQt5.kcmutils (libsForQt515.kcmutils ,plasma5Packages.kcmutils)
- libsForQt5.kdeclarative (libsForQt515.kdeclarative ,plasma5Packages.kdeclarative)
- libsForQt5.kded (libsForQt515.kded ,plasma5Packages.kded)
- libsForQt5.kdesignerplugin (libsForQt515.kdesignerplugin ,plasma5Packages.kdesignerplugin)
- libsForQt5.kinit (libsForQt515.kinit ,plasma5Packages.kinit)
- libsForQt5.kio (libsForQt515.kio ,plasma5Packages.kio)
- libsForQt5.knewstuff (libsForQt515.knewstuff ,plasma5Packages.knewstuff)
- libsForQt5.knotifyconfig (libsForQt515.knotifyconfig ,plasma5Packages.knotifyconfig)
- libsForQt5.kontactinterface (libsForQt515.kontactinterface ,plasma5Packages.kontactinterface)
- libsForQt5.kparts (libsForQt515.kparts ,plasma5Packages.kparts)
- libsForQt5.krunner (libsForQt515.krunner ,plasma5Packages.krunner)
- libsForQt5.ksmtp (libsForQt515.ksmtp ,plasma5Packages.ksmtp)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kxmlgui (libsForQt515.kxmlgui ,plasma5Packages.kxmlgui)
- libsForQt5.kxmlrpcclient (libsForQt515.kxmlrpcclient ,plasma5Packages.kxmlrpcclient)
- libsForQt5.plasma-framework (libsForQt515.plasma-framework ,plasma5Packages.plasma-framework)
- libsForQt5.sonnet (libsForQt515.sonnet ,plasma5Packages.sonnet)
- libsForQt514.frameworkintegration
- libsForQt514.kactivities
- libsForQt514.kbookmarks
- libsForQt514.kcmutils
- libsForQt514.kdeclarative
- libsForQt514.kdesignerplugin
- libsForQt514.kio
- libsForQt514.knewstuff
- libsForQt514.knotifyconfig
- libsForQt514.kparts
- libsForQt514.ktextwidgets
- libsForQt514.kxmlgui
- libsForQt514.kxmlrpcclient
- libsForQt514.sonnet
- python38Packages.aspell-python
- python38Packages.pyenchant
- python39Packages.aspell-python
- python39Packages.pyenchant

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

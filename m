From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: Add nuspell support
Date: Mon, 09 Aug 2021 03:24:11 +0000
Message-ID: <133205.c894926969@nixpkgs.nixlore.dev>
In-Reply-To: <133205@nixpkgs.nixlore.dev>
References: <133205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133205#issuecomment-894926969
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133205` at 0542f4e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.sopel <https://gist.github.com/043d717e0b21acb2f71e63d87bcb8331>
- python39Packages.sopel <https://gist.github.com/2e7be1e9407b92c8cc639133934e441d>

  255 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ...

  74 packages built successfully:

- bluefish
- bottles
- cherrytree
- denemo
- enchant (enchant2)
- evince (gnome.evince)
- fcitx
- fcitx-configtool
- fcitx-engines.anthy
- fcitx-engines.chewing
- fcitx-engines.cloudpinyin
- fcitx-engines.hangul
- fcitx-engines.libpinyin
- fcitx-engines.m17n
- fcitx-engines.mozc
- fcitx-engines.rime
- fcitx-engines.skk
- fcitx-engines.table-extra
- fcitx-engines.table-other
- fcitx-engines.unikey
- fcitx5
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-with-addons
- gImageReader
- gajim
- gnome-latex
- gnome.gedit
- gspell (gnome.gspell)
- gtkspell3
- gtkspellmm
- gtranslator
- gummi
- hexchat
- libime
- libsForQt5.fcitx-qt5 (libsForQt515.fcitx-qt5 ,plasma5Packages.fcitx-qt5)
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)
- libsForQt512.fcitx-qt5
- libsForQt512.fcitx5-qt
- libsForQt514.fcitx-qt5
- libsForQt514.fcitx5-qt
- mlterm
- modem-manager-gui
- mwic
- ocrfeeder
- octavePackages.miscellaneous
- octavePackages.vrml
- pan
- paperwork
- pond
- pyspread
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyenchant
- python38Packages.pygtkspellcheck
- python38Packages.skytemple-ssb-debugger
- python38Packages.sphinxcontrib-spelling
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyenchant
- python39Packages.pygtkspellcheck
- python39Packages.skytemple-ssb-debugger
- python39Packages.sphinxcontrib-spelling
- retext
- tryton
- xed-editor
- xfce.mousepad

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133205` at 0542f4e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- poedit
- spring
- springLobby

  3 packages failed to build:

- pond <https://gist.github.com/c5a9b18223753a2af43724d863a1fa3c>
- python38Packages.sopel <https://gist.github.com/6f2e0edd9218b31958181d87541dd141>
- python39Packages.sopel <https://gist.github.com/bf91facb77d029358533af55700a9f50>

  206 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  68 packages built successfully:

- bluefish
- denemo
- enchant (enchant2)
- evince (gnome.evince)
- fcitx
- fcitx-configtool
- fcitx-engines.anthy
- fcitx-engines.chewing
- fcitx-engines.cloudpinyin
- fcitx-engines.hangul
- fcitx-engines.libpinyin
- fcitx-engines.m17n
- fcitx-engines.mozc
- fcitx-engines.rime
- fcitx-engines.skk
- fcitx-engines.table-extra
- fcitx-engines.table-other
- fcitx-engines.unikey
- fcitx5
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-with-addons
- gImageReader
- gajim
- gitg (gnome.gitg)
- gnome-latex
- gnome.gedit
- gspell (gnome.gspell)
- gtkspell3
- gtkspellmm
- gtranslator
- gummi
- hexchat
- libime
- libsForQt5.fcitx-qt5 (libsForQt515.fcitx-qt5 ,plasma5Packages.fcitx-qt5)
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)
- libsForQt512.fcitx-qt5
- libsForQt512.fcitx5-qt
- libsForQt514.fcitx-qt5
- libsForQt514.fcitx5-qt
- modem-manager-gui
- ocrfeeder
- pan
- paperwork
- pyspread
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyenchant
- python38Packages.pygtkspellcheck
- python38Packages.skytemple-ssb-debugger
- python38Packages.sphinxcontrib-spelling
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyenchant
- python39Packages.pygtkspellcheck
- python39Packages.skytemple-ssb-debugger
- python39Packages.sphinxcontrib-spelling
- retext
- tryton
- xed-editor
- xfce.mousepad

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

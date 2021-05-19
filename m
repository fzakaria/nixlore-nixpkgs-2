From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Wed, 19 May 2021 22:39:12 +0000
Message-ID: <123726.c844544323@nixpkgs.nixlore.dev>
In-Reply-To: <123726@nixpkgs.nixlore.dev>
References: <123726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123726#issuecomment-844544323
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123726` at 8c1c0434 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  162 packages marked as broken and skipped:

- ams-lv2
- amuleDaemon
- artyFX
- belle-sip
- beret
- bless
- cassandra_2_1
- cassandra_2_2
- cl
- colmapWithCuda
- ...

  8 packages failed to build:

- airtame <https://gist.github.com/fce9a177df407d57bc6e4605d5adb7f0>
- docear <https://gist.github.com/4560c6d654da04ff6af9de2ebab26704>
- jrePlugin <https://gist.github.com/5c357fa4ab0f2a2a4047d9bc1c9a9c9c> (jre8Plugin)
- linuxsampler <https://gist.github.com/146a3a748eb895350e19db23b67e3516>
- oraclejre <https://gist.github.com/17e1bc77d3e98607a76a44efe795ce68> (oraclejre8)
- sorcer <https://gist.github.com/19cc600b86837d976f6107579f0992c3>
- speech-denoiser <https://gist.github.com/1f87b558015dadc98992c8fab4e95ba7>
- vcv-rack <https://gist.github.com/2731b634ad12197a94873e5ad18c9078>

  1031 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- abuse
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- afterstep
- ahoviewer
- alarm-clock-applet
- ...

  160 packages built successfully:

- SDL_mixer
- alloy (alloy5)
- alloy4
- amber-theme
- amoeba
- ant-bloody-theme
- ant-nebula-theme
- ant-theme
- antlr3 (antlr3_5)
- antlr3_4
- antlr4 (antlr4_8)
- apache-jena
- apache-jena-fuseki
- apacheKafka_2_4
- apacheKafka_2_5
- asciidoc-full
- avrdudess
- beauty-line-icon-theme
- blackbird
- cassandra (cassandra_3_11)
- cassandra_3_0
- charles3
- mint-x-icons (cinnamon.mint-x-icons)
- ckan
- cwiid
- davmail
- dbus_java
- diylc
- dracula-theme
- drip
- elasticmq-server-bin
- elasticsearch (elasticsearch6)
- elasticsearch-oss (elasticsearch6-oss)
- epkowa
- equilux-theme
- faba-icon-theme
- faust2alsa
- fomp
- fop
- galen
- gnome-icon-theme (gnome2.gnome-icon-theme ,gnome2.gnome_icon_theme ,gnome2.gnomeicontheme)
- gnome-themes-extra (gnome.gnome-themes-extra ,gnome.gnome-themes-standard ,gnome.gnome_themes_standard)
- gtk2 (gnome2.gtk ,gtk2-x11 ,xfce.gtk)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gnome2.libgnomeprint
- gradle (gradle_7)
- gradle_4 (gradle_4_10)
- gradle_5
- gradle_6
- greybird
- gtdialog
- gtk-engine-bluecurve
- gtk-engine-murrine
- gtk2fontsel
- gtk_engines
- gtkspell2
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- jasmin
- javaCup
- jdepend
- jing (jing-trang)
- jmol
- jpexs
- jre8 (jre8_headless)
- juno-theme
- keystore-explorer
- lash
- latencytop
- libappindicator-gtk2
- libdbusmenu-gtk2
- libfm-extra
- libindicator-gtk2
- libmatthew_java
- libunique
- lighthouse
- lilv
- lv2
- lv2bm
- marwaita
- marwaita-manjaro
- marwaita-peppermint
- marwaita-pop_os
- marwaita-ubuntu
- matcha-gtk-theme
- materia-theme
- mda_lv2
- menu-cache
- midisheetmusic
- mill
- mod-distortion
- mojave-gtk-theme
- molot-lite
- mp3info
- neko
- neo4j
- nordic
- nordic-polar
- numix-sx-gtk-theme
- openbox-menu
- orchis
- orion
- paper-gtk-theme
- parity-ui
- pdf2svg
- perl530Packages.InlineJava
- perl532Packages.InlineJava
- pinentry-qt
- plano-theme
- plantuml-server
- plujain-ramp
- pmd
- pop-gtk-theme
- python38Packages.kazoo
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.virtkey
- python39Packages.kazoo
- python39Packages.virtkey
- qiv
- quicksynergy
- rabbitmq-java-client
- raul
- rhino
- sane-frontends
- scala (scala_2_13)
- scala_2_10
- scala_2_11
- scala_2_12
- shades-of-gray-theme
- skeu
- smpeg
- snowblind
- solarc-gtk-theme
- spnavcfg
- sratom
- ssh-askpass-fullscreen
- stilo-themes
- suil-qt5
- sweethome3d.application
- sweethome3d.textures-editor
- talentedhack
- theme-jade1
- theme-obsidian2
- theme-vertex
- tomb
- trayer
- ubuntu-themes
- venta
- vimix-gtk-themes
- vscode
- vscode-with-extensions
- xbindkeys-config
- xmind
- xsensors
- xwinmosaic
- zookeeper
- zuki-themes

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:45:5:
```
   |
45 |     ./patches/gtk2-theme-paths.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:51:5:
```
   |
51 |     ./patches/2.0-darwin-x11.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:44:5:
```
   |
44 |     ./patches/2.0-immodules.cache.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:47:5:
```
   |
47 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123726` at 6da297c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  127 packages marked as broken and skipped:

- adobe-reader
- aldor
- aliceml
- amuleDaemon
- beret
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- ...

  1847 packages skipped due to time constraints:

- DisnixWebService
- R
- Sylk
- abcl
- abuse
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aegisub
- afterstep
- ...

  71 packages built successfully:

- SDL_mixer
- ant-bloody-theme
- ant-nebula-theme
- ant-theme
- blackbird
- colorpicker
- dracula-theme
- fomp
- gtk2 (gnome2.gtk ,gtk2-x11 ,xfce.gtk)
- gnome2.gtksourceview
- xfce.libglade (gnome2.libglade)
- gnome2.libgnomecanvas
- gnome2.libgnomecups
- gnome2.libgnomeprint
- gnome2.libgtkhtml
- libwnck (gnome2.libwnck ,libwnck2)
- gtk-engine-murrine
- gtk2fontsel
- gtk_engines
- gtkspell2
- gxmatcheq-lv2
- juno-theme
- lash
- latencytop
- libappindicator-gtk2
- libdbusmenu-gtk2
- libfm-extra
- libindicator-gtk2
- libunique
- lighthouse
- lilv
- lv2
- lv2bm
- menu-cache
- mod-distortion
- molot-lite
- mp3info
- noise-repellent
- nordic
- nordic-polar
- numix-sx-gtk-theme
- openbox-menu
- orion
- paper-gtk-theme
- plujain-ramp
- python38Packages.virtkey
- python39Packages.virtkey
- raul
- rubyPackages.cairo (rubyPackages_2_7.cairo)
- rubyPackages.cairo-gobject (rubyPackages_2_7.cairo-gobject)
- rubyPackages.glib2 (rubyPackages_2_7.glib2)
- rubyPackages_2_6.cairo
- rubyPackages_2_6.cairo-gobject
- rubyPackages_2_6.glib2
- rubyPackages_3_0.cairo
- rubyPackages_3_0.cairo-gobject
- rubyPackages_3_0.glib2
- shades-of-gray-theme
- smpeg
- snowblind
- spnavcfg
- sratom
- ssh-askpass-fullscreen
- talentedhack
- theme-jade1
- theme-obsidian2
- theme-vertex
- trayer
- verifast
- vimix-gtk-themes
- xwinmosaic

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:51:5:
```
   |
51 |     ./patches/2.0-darwin-x11.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:44:5:
```
   |
44 |     ./patches/2.0-immodules.cache.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:47:5:
```
   |
47 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/2.x.nix:45:5:
```
   |
45 |     ./patches/gtk2-theme-paths.patch
   |     ^
```

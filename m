From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] ant: 1.9.15 -> 1.9.16, 1.10.9 -> 1.10.11
Date: Sat, 17 Jul 2021 23:45:19 +0000
Message-ID: <130505.c881974766@nixpkgs.nixlore.dev>
In-Reply-To: <130505@nixpkgs.nixlore.dev>
References: <130505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130505#issuecomment-881974766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130505` at 4b9818b4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- odpdown
- polymake
- processing
- spring
- springLobby

  6 packages failed to build:

- arduino <https://gist.github.com/18cb18e1bb69750177ba7f052112fd4b>
- arduino-core <https://gist.github.com/f946bbbe2a3487bb35b9c5ce490384ec>
- ino <https://gist.github.com/a1755ae6d26b7267ea9c813b321e8620>
- junixsocket <https://gist.github.com/c7d141f3f2553481faa90c9642168e6a>
- teensyduino <https://gist.github.com/b4abeef45953a8f6fdf4389f8359cdb6>
- xtreemfs <https://gist.github.com/6c7d7e27b14c60feab745054d4582db9>

  7 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- rstudio
- unoconv

  65 packages built successfully:

- DisnixWebService
- abcl
- adapta-gtk-theme
- ant (apacheAnt)
- apacheAnt_1_9
- asciidoc-full
- asciidoc-full-with-plugins
- axis2
- btrbk
- buck
- ccache
- ccacheStdenv
- chrome-gnome-shell
- disorderfs
- domination
- fop
- freemind
- freenet
- gcs
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- hal-hardware-analyzer
- hdfview
- hydraAntLogger
- igraph
- ili2c
- jasmin
- javaCup
- jboss_mysql_jdbc
- jdepend
- jedit
- jing (jing-trang)
- jitsi
- jugglinglab
- rep (kakounePlugins.rep)
- key
- keycloak
- liquibase
- mkgmap
- mkgmap-splitter
- mysql_jdbc
- pantheon.elementary-session-settings
- phosh
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.scikit-tda
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph
- rabbitmq-java-client
- rhino
- squirrel-sql
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- tlaplus
- tomcat_mysql_jdbc
- udiskie
- xmloscopy

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/apache-ant/default.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/apache-ant/1.9.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130505` at 4b9818b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- processing

  6 packages failed to build:

- junit <https://gist.github.com/56931514cc48a0b1b661d074808e4acb>
- junixsocket <https://gist.github.com/ec13e1798f4c00edc9c758f8d2d866f0>
- mindustry <https://gist.github.com/171d7b1c41e3428e41ce4fd9eb10864e>
- mindustry-wayland <https://gist.github.com/84f05167aedae990220c12296810067d>
- spring <https://gist.github.com/2ac8bbf0333bd36aafa0d5defbe59af0>
- springLobby <https://gist.github.com/dbd0754c6b2c1f499529af11fca14523>

  10 packages skipped due to time constraints:

- hal-hardware-analyzer
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- polymake
- rstudio
- rstudioWrapper
- unoconv

  88 packages built successfully:

- DisnixWebService
- abcl
- adapta-gtk-theme
- ant (apacheAnt)
- apacheAnt_1_9
- arduino
- arduino-core
- areca
- asciidoc-full
- asciidoc-full-with-plugins
- atlassian-confluence
- axis2
- axoloti
- btrbk
- buck
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- disorderfs
- domination
- fop
- freemind
- freenet
- freetts
- gcs
- gephi
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- hdfview
- hydraAntLogger
- i2p
- igraph
- ili2c
- ino
- jameica
- jasmin
- java-service-wrapper
- javaCup
- javaPackages.jogl_2_3_2
- javacc
- jboss_mysql_jdbc
- jdepend
- jedit
- jing (jing-trang)
- jitsi
- jugglinglab
- rep (kakounePlugins.rep)
- key
- keycloak
- liquibase
- luksmeta
- martyr
- mkgmap
- mkgmap-splitter
- mysql_jdbc
- octavePackages.arduino
- pantheon.elementary-session-settings
- phosh
- projectlibre
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.scikit-tda
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph
- rabbitmq-java-client
- rhino
- squirrel-sql
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- tang
- teensyduino
- tlaplus
- tomcat_mysql_jdbc
- udiskie
- vuze
- xmloscopy
- xtreemfs

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/apache-ant/default.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/apache-ant/1.9.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

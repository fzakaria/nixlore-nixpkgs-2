From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gtk3: replace bugzilla patch with local file.
Date: Sat, 14 Aug 2021 01:59:32 +0000
Message-ID: <133841.c898793981@nixpkgs.nixlore.dev>
In-Reply-To: <133841@nixpkgs.nixlore.dev>
References: <133841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133841#issuecomment-898793981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133841` at c752f9e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- epsxe
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- googleearth-pro
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- impressive
- invoice2data
- jboss
- keyfinder
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- odpdown
- opentsdb
- pcsxr
- pdfdiff
- pig
- spark
- termplay
- tvheadend
- twinkle
- unicap
- vdrPlugins.xineliboutput
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  1 package failed to build:

- termius <https://gist.github.com/f4f204132ef9b184fb1d96f38e5c652f>

  4089 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- Sylk
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- ...

  48 packages built successfully:

- _1password-gui
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- azuredatastudio
- bitwig-studio (bitwig-studio3)
- bluejeans-gui
- electron (electron_12)
- enpass
- exodus
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gnome.zenity
- gssdp
- gupnp
- gupnp-igd
- hubstaff
- jitsi-meet-electron
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libwnck3
- networkmanager
- nice-dcv-client
- nix-tour
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- postman
- rofi
- signumone-ks
- stoken
- sublime3 (sublime3Packages.sublime3)
- sublime3-dev (sublime3Packages.sublime3-dev)
- teams
- upwork
- vimPlugins.vCoolor-vim
- vivaldi
- vscode
- vscode-fhs
- vscode-with-extensions
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)

  5 suggestions:

- warning: unused-argument

Unused argument: `gmp`.
Near pkgs/development/libraries/gtk/3.x.nix:31:3:
```
   |
31 | , gmp
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/3.x.nix:79:5:
```
   |
79 |     ./patches/3.0-immodules.cache.patch
   |     ^
```
- warning: unused-argument

Unused argument: `x11Support`.
Near pkgs/development/libraries/gtk/3.x.nix:37:3:
```
   |
37 | , x11Support ? stdenv.isLinux
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/gtk/3.x.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/3.x.nix:80:5:
```
   |
80 |     ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133841` at c752f9e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  79 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- asymptote
- betaflight-configurator
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- devede
- electron_3
- electron_4
- electron_5
- exodus
- gmtk
- gnome_mplayer
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- gtkd
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- impressive
- invoice2data
- isabelle
- jboss
- keyfinder
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_testing_bcachefs.akvcam
- luxcorerender
- mame
- obs-ndi
- odpdown
- openems
- opentsdb
- pcsxr
- pdfdiff
- pig
- poedit
- polymake
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.tensorflowWithCuda
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.tensorflowWithCuda
- qlandkartegt
- sonic-pi
- spark
- spotifywm
- spring
- springLobby
- termplay
- tilix
- tlaps
- tvheadend
- twinkle
- unicap
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  3434 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- adoptopenjdk-hotspot-bin-16
- adoptopenjdk-icedtea-web
- ...

  28 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gupnp
- gupnp-igd
- libcanberra-gtk3
- libdbusmenu-gtk3
- libnice
- libproxy
- libwnck3
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- rofi
- stoken
- vscode
- vscode-with-extensions
- xfce.libxfce4util
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)

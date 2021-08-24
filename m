From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.6.1 -> 3.6.2
Date: Tue, 24 Aug 2021 12:02:08 +0000
Message-ID: <135274.c904576530@nixpkgs.nixlore.dev>
In-Reply-To: <135274@nixpkgs.nixlore.dev>
References: <135274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135274#issuecomment-904576530
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135274` at da371657 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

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
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- invoice2data
- jboss
- keyfinder
- linuxKernel.packages.hardkernel_4_14.akvcam
- linuxKernel.packages.hardkernel_4_14.virtualbox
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
- unifi-video
- vdrPlugins.xineliboutput
- xpdf

  4340 packages skipped due to time constraints:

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

  53 packages built successfully:

- _1password-gui
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- azuredatastudio
- bitwig-studio (bitwig-studio4)
- bitwig-studio3
- bluejeans-gui
- cinnamon.bulky
- electron (electron_13)
- enpass
- exodus
- fsearch
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gnome.zenity
- gssdp
- gupnp
- gupnp-igd
- hubstaff
- icecat-bin
- iwgtk
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libwnck
- mate.libmatekbd
- networkmanager
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- postman
- rofi
- sassc
- signumone-ks
- songrec
- stoken
- szyszka
- teams
- tonelib-gfx
- tonelib-jam
- upwork
- vivaldi
- vscode
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xflux-gui
- xsnow
- yandex-browser

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/sassc/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```

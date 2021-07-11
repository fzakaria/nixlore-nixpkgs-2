From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.27 -> 3.24.30
Date: Sun, 11 Jul 2021 05:55:11 +0000
Message-ID: <129896.c877746183@nixpkgs.nixlore.dev>
In-Reply-To: <129896@nixpkgs.nixlore.dev>
References: <129896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129896#issuecomment-877746183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129896` at 0be86875 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages marked as broken and skipped:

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
- xpdf

  4235 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- Sylk
- _1password-gui
- abcl
- abiword
- adapta-gtk-theme
- ...

  31 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- cinnamon.bulky
- enpass
- fsearch
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gnome.zenity
- gssdp
- gupnp
- gupnp-igd
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libwnck
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- songrec
- stoken
- sublime3 (sublime3Packages.sublime3)
- sublime3-dev (sublime3Packages.sublime3-dev)
- sublime4
- sublime4-dev
- tuna
- vimPlugins.vCoolor-vim
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xsnow

  4 suggestions:

- warning: unused-argument

Unused argument: `gmp`.
Near pkgs/development/libraries/gtk/3.x.nix:31:3:
```
   |
31 | , gmp
   |   ^
```
- warning: unused-argument

Unused argument: `x11Support`.
Near pkgs/development/libraries/gtk/3.x.nix:37:3:
```
   |
37 | , x11Support ? stdenv.isLinux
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
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk/3.x.nix:81:5:
```
   |
81 |     (fetchpatch {
   |     ^
```

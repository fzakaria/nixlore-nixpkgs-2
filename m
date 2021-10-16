From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: support cross-compilation
Date: Sat, 16 Oct 2021 00:49:08 +0000
Message-ID: <141792.c944828246@nixpkgs.nixlore.dev>
In-Reply-To: <141792@nixpkgs.nixlore.dev>
References: <141792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141792#issuecomment-944828246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141792` at c895c947 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  69 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- asymptote
- betaflight-configurator
- cassandra_2_1
- cassandra_2_2
- collectd
- collectd-data
- colmapWithCuda
- devede
- easyeffects
- echidna
- electron_3
- electron_4
- electron_5
- emuflight-configurator
- exodus
- gmtk
- gnome_mplayer
- gtkd
- impressive
- invoice2data
- isabelle
- jboss
- keyfinder
- luxcorerender
- mame
- obs-studio-plugins.obs-ndi
- odpdown
- openems
- pcsxr
- pdfdiff
- pig
- poedit
- polymake
- processing
- pulseeffects-legacy
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.tensorflowWithCuda
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.tensorflowWithCuda
- qlandkartegt
- siril
- spark
- spark2
- spark3
- spotifywm
- spring
- springLobby
- tilix
- tlaps
- twinkle
- unetbootin
- unicap
- xpdf

  3697 packages skipped due to time constraints:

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

  42 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- fsearch
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- tracker (gnome.tracker)
- gnonograms
- gssdp
- gupnp
- gupnp-igd
- iwgtk
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libsoup_3
- libwnck
- mate.libmatekbd
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- snixembed
- songrec
- stoken
- szyszka
- themechanger
- tonelib-gfx
- tonelib-jam
- tuna
- whitesur-icon-theme
- xfce.libxfce4util
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xflux-gui
- xsnow

--------

Result of `nixpkgs-review pr 141792` at c895c947 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages marked as broken and skipped:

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
- googleearth-pro
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- invoice2data
- jboss
- keyfinder
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- pcsxr
- pdfdiff
- pig
- twinkle
- unicap
- unifi-video
- vdrPlugins.xineliboutput
- xpdf

  4437 packages skipped due to time constraints:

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

  40 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- bluejeans-gui
- fsearch
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- tracker (gnome.tracker)
- gnome.zenity
- gssdp
- gupnp
- gupnp-igd
- hubstaff
- imagination
- iwgtk
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libsoup_3
- libwnck
- mate.libmatekbd
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- snixembed
- songrec
- stoken
- szyszka
- themechanger
- whitesur-icon-theme
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xflux-gui
- xsnow

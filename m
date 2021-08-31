From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.68.3 -> 2.68.4
Date: Tue, 31 Aug 2021 21:12:29 +0000
Message-ID: <136217.c909643072@nixpkgs.nixlore.dev>
In-Reply-To: <136217@nixpkgs.nixlore.dev>
References: <136217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136217#issuecomment-909643072
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136217` at 0074a8fb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  116 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- autotrace
- blastem
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlang_basho_R16B02
- eterm
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gitin
- globalplatform
- gnash
- gogoclient
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gtmess
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- impressive
- invoice2data
- jboss
- jfbpdf
- jfbview
- k2pdfopt
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvirt_5_9_0
- linuxKernel.packages.hardkernel_4_14.akvcam
- linuxKernel.packages.hardkernel_4_14.amdgpu-pro
- linuxKernel.packages.hardkernel_4_14.openrazer
- linuxKernel.packages.hardkernel_4_14.prl-tools
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.hardkernel_4_14.virtualboxGuestAdditions
- linuxKernel.packages.hardkernel_4_14.xpadneo
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
- mrxvt
- mupdf_1_17
- obinskit
- odpdown
- openrw
- opentsdb
- oven-media-engine
- ovftool
- pcsxr
- pdfdiff
- pgadmin
- pig
- plover.stable
- riak
- ring-daemon
- scallion
- scribus
- scyther
- spark
- stepmania
- termplay
- torchat
- twinkle
- unicap
- unifi-video
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- winpdb
- xpdf
- xsw
- zgv

  2 packages failed to build:

- linuxKernel.packages.linux_4_4.amdgpu-pro <https://gist.github.com/5ebdd5dc32f099bd69c740102a258884>
- linuxPackages.amdgpu-pro <https://gist.github.com/8be98b8d010c037a39b0cfa954ed6e6c> (linuxKernel.packages.linux_5_10.amdgpu-pro)

  11641 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  68 packages built successfully:

- at-spi2-atk
- at-spi2-core
- atk (gnome.atk ,gnome2.atk)
- avahi
- cairo (gnome2.cairo)
- cnijfilter2
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dejavu_fonts
- desktop-file-utils
- disnix
- dysnomia
- ell
- fontconfig
- fontforge (fontforge-fonttools ,python39Packages.fontforge)
- gd
- glib (gnome.glib ,gnome2.glib)
- gobject-introspection (gnome.gobject-introspection)
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- libgudev (gnome.libgudev)
- libsoup (gnome.libsoup)
- tracker (gnome.tracker)
- vala (gnome.vala ,vala_0_52)
- gnome2.libIDL
- pango (gnome2.pango)
- gnomeExtensions.clock-override
- gnomeExtensions.tilingnome
- gts
- harfbuzz
- icinga2
- icinga2-agent
- iptsd
- json-glib
- lib2geom
- libass
- libemf2svg
- libgmpris
- libinput
- libjack2
- libmbim
- libmms
- libudev0-shim
- libva
- libva-minimal
- libvisual
- libwacom
- libxkbcommon (libxkbcommon_8)
- media-player-info
- procps
- python39Packages.dbus-python
- python39Packages.pycairo
- python39Packages.pygobject3
- python39Packages.pyudev
- seatd
- segger-ozone
- shared-mime-info
- udev (systemd)
- tix
- tk (tk-8_6)
- vpnc-scripts
- wayland-protocols
- wayland-scanner
- wrapGAppsNoGuiHook
- xdg-dbus-proxy
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

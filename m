From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnutls: 3.7.1 -> 3.7.2
Date: Fri, 11 Jun 2021 01:34:37 +0000
Message-ID: <126514.c859196312@nixpkgs.nixlore.dev>
In-Reply-To: <126514@nixpkgs.nixlore.dev>
References: <126514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126514#issuecomment-859196312
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126514` at 5945d9c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  126 packages marked as broken and skipped:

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
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gitin
- globalplatform
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- go_1_14
- gogoclient
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- impressive
- invoice2data
- jboss
- k2pdfopt
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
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
- natron
- nomad_0_12
- obinskit
- ocropus
- odpdown
- openrw
- opentsdb
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- riak
- ring-daemon
- scribus
- scyther
- sipwitch
- spark
- staruml
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- winpdb
- xpdf
- xsw
- yaxg
- zgv

  9201 packages skipped due to time constraints:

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

  35 packages built successfully:

- at-spi2-atk
- at-spi2-core
- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dnsmasq
- fluidsynth
- libgudev (gnome.libgudev)
- libsecret (gnome.libsecret)
- tracker (gnome.tracker)
- gnutls
- libatasmart
- libinput
- libjack2
- libmanette
- libmbim
- libmicrohttpd (libmicrohttpd_0_9_71)
- libpulseaudio (libpulseaudio-vanilla)
- libudev0-shim
- libwacom
- media-player-info
- openal (openalSoft)
- perl532Packages.NetDBus
- postgresql (postgresql_11)
- procps
- ps (unixtools.ps)
- python38Packages.dbus-python
- python38Packages.pyudev
- samsung-unified-linux-driver_1_00_36
- samsung-unified-linux-driver_1_00_37
- udev (systemd)
- vpnc-scripts
- wrapGAppsNoGuiHook

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/gnutls/default.nix:22:3:
```
   |
22 |   name = "gnutls-${version}";
   |   ^
```
Near pkgs/development/libraries/gnutls/default.nix:23:10:
```
   |
23 |   inherit version;
   |          ^
```

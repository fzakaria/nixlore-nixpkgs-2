From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.13.1 -> 1.13.2
Date: Mon, 16 Aug 2021 10:13:12 +0000
Message-ID: <134239.c899392065@nixpkgs.nixlore.dev>
In-Reply-To: <134239@nixpkgs.nixlore.dev>
References: <134239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134239#issuecomment-899392065
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134239` at 36e9d30c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  123 packages marked as broken and skipped:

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
- hplip_3_16_11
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
- unifi-video
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- winpdb
- xpdf
- xsw
- zgv

  1 package failed to build:

- myserver <https://gist.github.com/7019d2471944a4a85a7bbd0c2f99f616>

  10409 packages skipped due to time constraints:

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

  46 packages built successfully:

- SDL2
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- at-spi2-atk
- at-spi2-core
- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dnsmasq
- fluidsynth
- ghostscript (ghostscriptX)
- gtk3 (gnome.gtk ,gtk3-x11)
- libgudev (gnome.libgudev)
- libsecret (gnome.libsecret)
- tracker (gnome.tracker)
- gnome2.GConf
- gnutls
- gssdp
- gupnp
- gupnp-igd
- libcamera
- libinput
- libjack2
- libmicrohttpd (libmicrohttpd_0_9_71)
- libpulseaudio (libpulseaudio-vanilla)
- libwacom
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- pcsclite
- polkit
- procps
- python39Packages.dbus-python
- python39Packages.flask
- python39Packages.ipython
- python39Packages.matplotlib
- python39Packages.matplotlib-inline
- python39Packages.python-dotenv
- python39Packages.pyudev
- stoken
- udev (systemd)
- unbound
- vpnc-scripts
- wrapGAppsHook
- wrapGAppsNoGuiHook

  6 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-R/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/lzfaagfiq6g7a5rf71vdm909yvvfx8f7-unbound-1.13.2-lib/lib/libunbound.la'
Near pkgs/tools/networking/unbound/default.nix:87:0:
```
   |
87 |     description = "Validating, recursive, and caching DNS resolver";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-R/nix/store/7ljf7rycgf93rzc2yfxi3yra7sgnnasg-nettle-3.7.3-dev/lib' doesn't match anything in file '/nix/store/lzfaagfiq6g7a5rf71vdm909yvvfx8f7-unbound-1.13.2-lib/lib/libunbound.la'
Near pkgs/tools/networking/unbound/default.nix:87:0:
```
   |
87 |     description = "Validating, recursive, and caching DNS resolver";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-R/nix/store/18avsacksxb6r2g518pnlrk3ainq051m-libevent-2.1.12-dev/lib' doesn't match anything in file '/nix/store/lzfaagfiq6g7a5rf71vdm909yvvfx8f7-unbound-1.13.2-lib/lib/libunbound.la'
Near pkgs/tools/networking/unbound/default.nix:87:0:
```
   |
87 |     description = "Validating, recursive, and caching DNS resolver";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/unbound/default.nix:40:3:
```
   |
40 |   buildInputs = [ openssl nettle expat libevent ]
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-L/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/lzfaagfiq6g7a5rf71vdm909yvvfx8f7-unbound-1.13.2-lib/lib/libunbound.la'
Near pkgs/tools/networking/unbound/default.nix:87:0:
```
   |
87 |     description = "Validating, recursive, and caching DNS resolver";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-R/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/lib' doesn't match anything in file '/nix/store/lzfaagfiq6g7a5rf71vdm909yvvfx8f7-unbound-1.13.2-lib/lib/libunbound.la'
Near pkgs/tools/networking/unbound/default.nix:87:0:
```
   |
87 |     description = "Validating, recursive, and caching DNS resolver";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

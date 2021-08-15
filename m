From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: 1.7 -> 1.8
Date: Sun, 15 Aug 2021 08:32:56 +0000
Message-ID: <133992.c899016051@nixpkgs.nixlore.dev>
In-Reply-To: <133992@nixpkgs.nixlore.dev>
References: <133992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133992#issuecomment-899016051
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133992` at ee6fe0a1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- dcraw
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
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.xpadneo
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
- minergate
- mrxvt
- mupdf_1_17
- natron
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
- rainbowstream
- riak
- ring-daemon
- scallion
- scribus
- scyther
- spark
- staruml
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- unifi-video
- varnish62
- varnish63
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- volatility
- vp
- winpdb
- xpdf
- xsw
- zgv

  16118 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- OSCAR
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- ...

  24 packages built successfully:

- atk (gnome.atk ,gnome2.atk)
- cairo (gnome2.cairo)
- fontconfig
- fontforge (fontforge-fonttools ,python39Packages.fontforge)
- gd
- gdk-pixbuf (gnome.gdk-pixbuf)
- gobject-introspection (gnome.gobject-introspection)
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- pango (gnome2.pango)
- harfbuzz
- json-glib
- lcms2
- libass
- libdeflate
- libdevil-nox
- libmng
- libnotify
- libtiff
- libwebp
- openjpeg
- openslide
- python39Packages.pycairo
- python39Packages.pygobject3
- xorg.libXft

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/libraries/libdeflate/default.nix:20:3:
```
   |
20 |   configurePhase = ''
   |   ^
```

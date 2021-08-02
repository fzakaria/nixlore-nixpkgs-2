From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: replace name with pname&version
Date: Mon, 02 Aug 2021 10:21:53 +0000
Message-ID: <132403.c890910494@nixpkgs.nixlore.dev>
In-Reply-To: <132403@nixpkgs.nixlore.dev>
References: <132403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132403#issuecomment-890910494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132403` at 6f5ee12a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  118 packages marked as broken and skipped:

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
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.xpadneo
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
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
- swift
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- unifi-video
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- volatility
- vp
- winpdb
- xpdf
- xsw
- zgv

  16586 packages skipped due to time constraints:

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

  4 packages built successfully:

- giflib
- man (man-db)
- w3m-batch
- xmlto

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/man-db/default.nix:76:3:
```
   |
76 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/man-db/default.nix:79:5:
```
   |
79 |     license = licenses.gpl2;
   |     ^
```

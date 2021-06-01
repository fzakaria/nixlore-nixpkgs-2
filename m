From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-topology-conf: 1.2.4 -> 1.2.5
Date: Tue, 01 Jun 2021 15:06:55 +0000
Message-ID: <125227.c852202116@nixpkgs.nixlore.dev>
In-Reply-To: <125227@nixpkgs.nixlore.dev>
References: <125227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125227#issuecomment-852202116
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125227` at 182bc44b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  87 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- attract-mode
- blastem
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dr14_tmeter
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- epsxe
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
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
- grass
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- jboss
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.mwprocapture
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.xpadneo
- loxodo
- metamorphose2
- natron
- obinskit
- odpdown
- openrw
- opentsdb
- oven-media-engine
- pcsxr
- pig
- plover.stable
- ring-daemon
- scyther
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
- xsw
- yaxg
- zgv

  3571 packages skipped due to time constraints:

- CHOWTapeModel
- DisnixWebService
- EmptyEpsilon
- MIDIVisualizer
- MMA
- R
- SDL
- SDL2
- SDL2_gfx
- SDL2_image
- ...

  8 packages built successfully:

- alsa-topology-conf
- alsaLib
- audiofile
- flite
- mpg123
- sndio
- sutils
- zita-alsa-pcmi

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/alsa-topology-conf/default.nix:4:3:
```
  |
4 |   name = "alsa-topology-conf-${version}";
  |   ^
```
Near pkgs/os-specific/linux/alsa-topology-conf/default.nix:5:3:
```
  |
5 |   version = "1.2.5";
  |   ^
```

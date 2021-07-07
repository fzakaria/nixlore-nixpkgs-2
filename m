From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] openexr: 2.5.3 -> 2.5.7
Date: Wed, 07 Jul 2021 09:23:13 +0000
Message-ID: <129505.c875442701@nixpkgs.nixlore.dev>
In-Reply-To: <129505@nixpkgs.nixlore.dev>
References: <129505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129505#issuecomment-875442701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129505` at 50af195f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  171 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- asymptote
- attract-mode
- autotrace
- betaflight-configurator
- blastem
- bless
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- embree
- embree2
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- flamerobin
- forge
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gopro
- grass
- gtkd
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- intel-compute-runtime
- intel-media-driver
- invoice2data
- isabelle
- jboss
- jre8Plugin
- jrePlugin
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvmi
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_testing_bcachefs.akvcam
- loxodo
- luxcorerender
- mame
- metamorphose2
- natron
- obs-ndi
- odpdown
- openems
- openrw
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- pcsxr
- pdfdiff
- photoflow
- pig
- plover.stable
- poedit
- polymake
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.pygmt
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.pygmt
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- rocm-opencl-icd
- rocm-opencl-runtime
- scribus
- sonic-pi
- spark
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tlaps
- torchat
- truvari
- tvheadend
- twinkle
- unicap
- vbam
- vcs
- winpdb
- wt
- wt3
- wt4
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- yosys-bluespec

  12172 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- R
- SDL2
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- SDL2_net
- ...

  3 packages built successfully:

- ilmbase
- libdevil-nox
- openexr

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/openexr/default.nix:34:3:
```
   |
34 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 129505` at 50af195f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  101 packages marked as broken and skipped:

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
- autotrace
- blastem
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- docear
- dockbarx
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
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- invoice2data
- javacard-devkit
- jboss
- jre8Plugin
- jrePlugin
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
- natron
- obinskit
- odpdown
- openrw
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- oven-media-engine
- pcsxr
- pdfdiff
- pig
- plover.stable
- processing
- ring-daemon
- scribus
- scyther
- spark
- sqldeveloper
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- winpdb
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  13131 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- OSCAR
- R
- SDL2
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- ...

  3 packages built successfully:

- ilmbase
- libdevil-nox
- openexr

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/openexr/default.nix:34:3:
```
   |
34 |   meta = with lib; {
   |   ^
```

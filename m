From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: switch to pname + version
Date: Tue, 24 Aug 2021 11:17:32 +0000
Message-ID: <135529.c904549885@nixpkgs.nixlore.dev>
In-Reply-To: <135529@nixpkgs.nixlore.dev>
References: <135529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135529#issuecomment-904549885
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135529` at e5ccbd22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  90 packages marked as broken and skipped:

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
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dvd-slideshow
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
- jfbpdf
- jfbview
- k2pdfopt
- keyfinder
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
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
- riak
- ring-daemon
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
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- winpdb
- xpdf

  14466 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- SDL_mixer
- Sylk
- _1password-gui
- ...

  8 packages built successfully:

- djvulibre
- librsvg (gnome.librsvg)
- pango (gnome2.pango)
- harfbuzz
- iconnamingutils
- imagemagick
- libass
- sphinx (python39Packages.sphinx)

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/harfbuzz/default.nix:35:3:
```
   |
35 |   name = "harfbuzz${optionalString withIcu "-icu"}";
   |   ^
```
Near pkgs/development/libraries/harfbuzz/default.nix:36:10:
```
   |
36 |   inherit version;
   |          ^
```
- warning: unused-argument

Unused argument: `fontconfig`.
Near pkgs/development/libraries/harfbuzz/default.nix:7:3:
```
  |
7 | , fontconfig
  |   ^
```
--------

Result of `nixpkgs-review pr 135529` at e5ccbd22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  183 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- ams-lv2
- artyFX
- asymptote
- autotrace
- betaflight-configurator
- bless
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- dvd-slideshow
- easyeffects
- echidna
- electron_3
- electron_4
- electron_5
- emuflight-configurator
- evilvte
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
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
- gpu-burn
- grass
- green-pdfviewer
- gtkd
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- impressive
- invoice2data
- isabelle
- jboss
- jfbpdf
- jfbview
- k2pdfopt
- k3d
- keyfinder
- libgroove
- librealsenseWithCuda
- libvmi
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_testing_bcachefs.akvcam
- loxodo
- luxcorerender
- magma
- mame
- meo
- metamorphose2
- mupdf_1_17
- mvapich
- natron
- nixui
- nvtop
- obs-studio-plugins.obs-ndi
- ocropus
- odpdown
- openems
- openrw
- opentsdb
- pcsxr
- pdfdiff
- pgadmin
- photoflow
- pig
- plover.stable
- poedit
- polymake
- processing
- pulseeffects-legacy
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
- python38Packages.pycuda
- python38Packages.pygmt
- python38Packages.pynvml
- python38Packages.pyrealsense2WithCuda
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.pycuda
- python39Packages.pygmt
- python39Packages.pynvml
- python39Packages.pyrealsense2WithCuda
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pytorchWithCuda
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.tensorflowWithCuda
- python39Packages.textacy
- python39Packages.thinc
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- scribus
- siril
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
- truecrack-cuda
- truvari
- tvheadend
- twinkle
- unetbootin
- unicap
- vbam
- vcs
- winpdb
- xpdf
- yosys-bluespec
- zandronum

  13415 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- R
- SDL_Pango
- SDL_mixer
- abcl
- abcm2ps
- abiword
- ...

  3 packages built successfully:

- pango (gnome2.pango)
- harfbuzz
- libass

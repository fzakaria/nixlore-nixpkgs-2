From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.05] python3Packages.django: 2.2.22 -> 2.2.24; python3Packages.django3_: 3.2.2 -> 3.2.4
Date: Thu, 03 Jun 2021 01:14:13 +0000
Message-ID: <125436.c853486490@nixpkgs.nixlore.dev>
In-Reply-To: <125436@nixpkgs.nixlore.dev>
References: <125436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125436#issuecomment-853486490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125436` at db7ab2c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  185 packages marked as broken and skipped:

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
- cuter
- deeptools
- devede
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- erlangR18
- erlangR19
- evilvte
- exodus
- firestarter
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
- green-pdfviewer
- gtkd
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- invoice2data
- isabelle
- jboss
- jre8Plugin
- jrePlugin
- k2pdfopt
- k3d
- keyfinder
- lfe_1_2
- libvmi
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.dpdk
- loxodo
- luxcorerender
- magma
- mame
- meo
- metamorphose2
- natron
- nixui
- nvtop
- obs-ndi
- ocropus
- odpdown
- onedrive
- openems
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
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
- python38Packages.pycuda
- python38Packages.pygmt
- python38Packages.pynvml
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pytorchWithCuda
- python38Packages.spacy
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
- python39Packages.pycuda
- python39Packages.pygmt
- python39Packages.pynvml
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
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
- unetbootin
- unicap
- vcs
- winpdb
- wt
- wt3
- wt4
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- yaws
- yaxg
- yosys-bluespec
- zandronum

  12566 packages skipped due to time constraints:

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

  4 packages built successfully:

- python38Packages.django (python38Packages.django_2)
- python38Packages.django_3
- python38Packages.pytest-django
- python38Packages.typogrify

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
--------

Result of `nixpkgs-review pr 125436` at db7ab2c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  105 packages marked as broken and skipped:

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
- cuter
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- epsxe
- erlangR18
- erlangR19
- erlang_basho_R16B02
- evilvte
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
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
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
- k2pdfopt
- keyfinder
- lfe_1_2
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
- natron
- obinskit
- ocropus
- odpdown
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- processing
- riak
- scribus
- scyther
- spark
- sqldeveloper
- staruml
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.xineliboutput
- winpdb
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- yaws
- yaxg

  13587 packages skipped due to time constraints:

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

  3 packages built successfully:

- python38Packages.django (python38Packages.django_2)
- python38Packages.django_3
- python38Packages.typogrify

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```

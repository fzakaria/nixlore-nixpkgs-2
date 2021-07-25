From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20210522-3.1 -> 20210714-3.1
Date: Sun, 25 Jul 2021 01:52:54 +0000
Message-ID: <131339.c886135020@nixpkgs.nixlore.dev>
In-Reply-To: <131339@nixpkgs.nixlore.dev>
References: <131339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131339#issuecomment-886135020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131339` at 8726184b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  138 packages marked as broken and skipped:

- airtame
- apksigcopier
- asymptote
- autotrace
- betaflight-configurator
- bless
- cargo-rr
- cassandra_2_1
- cassandra_2_2
- deeptools
- devede
- dust
- dvd-slideshow
- easyeffects
- electron_3
- electron_4
- electron_5
- embree
- embree2
- emuflight-configurator
- fdroidserver
- gb-backup
- git-dit
- globalplatform
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr
- gopro
- gppcscconnectionplugin
- gpshell
- grass
- gtkd
- impressive
- intecture-cli
- intel-compute-runtime
- invoice2data
- isabelle
- jboss
- k2pdfopt
- libvmi
- luxcorerender
- mpich
- mvapich
- natron
- nixui
- obs-studio-plugins.obs-ndi
- odpdown
- openems
- openssh_gssapi
- openssh_hpn
- opentsdb
- pcsxr
- photoflow
- pig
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
- python38Packages.pygmt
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
- python39Packages.pygmt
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
- scribus
- shellinabox
- shotgun
- siril
- sonic-pi
- spark
- split2flac
- spotifywm
- spring
- springLobby
- swift
- termplay
- tilix
- tlaps
- truvari
- tvheadend
- vcs
- yosys-bluespec

  13043 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- Fabric (python39Packages.Fabric)
- MIDIVisualizer
- R
- _389-ds-base
- abcl
- abiword
- accountsservice
- ...

  2 packages built successfully:

- libedit
- openssh

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libedit/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```

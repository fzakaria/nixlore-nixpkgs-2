From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: Fix cross-compiling
Date: Mon, 31 May 2021 00:33:41 +0000
Message-ID: <125000.c851092735@nixpkgs.nixlore.dev>
In-Reply-To: <125000@nixpkgs.nixlore.dev>
References: <125000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125000#issuecomment-851092735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125000` at ae89722f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  78 packages marked as broken and skipped:

- asymptote
- autotrace
- cassandra_2_1
- cassandra_2_2
- deeptools
- devede
- dvd-slideshow
- gopro
- grass
- hydrus
- impressive
- invoice2data
- libvmi
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_testing_bcachefs.dpdk
- natron
- odpdown
- opentsdb
- photoflow
- pig
- polymake
- processing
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
- scribus
- spark
- split2flac
- spring
- springLobby
- truvari
- vcs
- yosys-bluespec

  8313 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agdaPackages.agda-categories
- ...

  9 packages built successfully:

- gimp (gimpPlugins.gimp)
- imagemagick
- imagemagick6
- imagemagickBig
- imv
- libheif
- libwmf
- rav1e
- vips

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/rav1e/default.nix:54:5:
```
   |
54 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 125000` at ae89722f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- autotrace
- cassandra_2_1
- cassandra_2_2
- dvd-slideshow
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- invoice2data
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- opentsdb
- pig
- scribus
- spark

  8587 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agda (agdaPackages.agda)
- ...

  9 packages built successfully:

- glimpse (glimpsePlugins.gimp)
- imagemagick
- imagemagick6
- imagemagickBig
- imv
- libheif
- libwmf
- rav1e
- vips

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/rav1e/default.nix:54:5:
```
   |
54 |     maintainers = [ ];
   |     ^
```

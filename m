From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] imagemagick: 7.1.0-6 -> 7.1.0-8
Date: Thu, 23 Sep 2021 17:22:22 +0000
Message-ID: <139198.c926009234@nixpkgs.nixlore.dev>
In-Reply-To: <139198@nixpkgs.nixlore.dev>
References: <139198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139198#issuecomment-926009234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139198` at 3d10df3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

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
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- opentsdb
- pig
- scribus
- spark

  8567 packages skipped due to time constraints:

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

  8 packages built successfully:

- betterlockscreen
- fontpreview
- imagemagick
- multilockscreen
- sphinx (python38Packages.sphinx)
- python39Packages.sphinx
- soulseekqt
- xscast

--------

Result of `nixpkgs-review pr 139198` at 3d10df3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  75 packages marked as broken and skipped:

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

  1 package failed to build:

- synfigstudio <https://gist.github.com/53c5761bea7843390b64f841589f9fd7>

  8302 packages skipped due to time constraints:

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

  6 packages built successfully:

- betterlockscreen
- fontpreview
- imagemagick
- multilockscreen
- sphinx (python38Packages.sphinx)
- python39Packages.sphinx

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

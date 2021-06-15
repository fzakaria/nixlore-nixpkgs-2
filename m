From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] openblas: disable AVX512, make optional
Date: Tue, 15 Jun 2021 14:53:46 +0000
Message-ID: <126942.c861568691@nixpkgs.nixlore.dev>
In-Reply-To: <126942@nixpkgs.nixlore.dev>
References: <126942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126942#issuecomment-861568691
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126942` at 95bb2c37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  53 packages marked as broken and skipped:

- blastem
- cassandra_2_1
- cassandra_2_2
- curaByDagoma
- cura_stable
- displaycal
- dockbarx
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
- impressive
- invoice2data
- julia
- julia-lts
- julia_10
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
- ocropus
- odpdown
- opentsdb
- pdfread
- pig
- plover.stable
- processing
- rainbowstream
- scribus
- scyther
- spark
- termplay
- torchat
- winpdb
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- yaxg

  2 packages failed to build:

- python38Packages.descartes <https://gist.github.com/870b2d4927763934f717926b7a97760d>
- python39Packages.descartes <https://gist.github.com/b83c41f2ba67ad2fdbd5eea04d0f7e13>

  3074 packages skipped due to time constraints:

- DisnixWebService
- MACS2
- MIDIVisualizer
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  128 packages built successfully:

- arpack
- auditBlasHook
- black (python38Packages.black)
- blas
- csdp
- lapack
- openblas
- openblasCompat
- python38Packages.Rtree
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.aioresponses
- python38Packages.arrayqueues
- python38Packages.backports_functools_lru_cache
- python38Packages.bokeh
- python38Packages.boto
- python38Packages.bottleneck
- python38Packages.brotlipy
- python38Packages.colorcet
- python38Packages.colorspacious
- python38Packages.construct
- python38Packages.emcee
- python38Packages.fastprogress
- python38Packages.folium
- python38Packages.fsspec
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-core
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-testutils
- python38Packages.google-resumable-media
- python38Packages.httpbin
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imagecodecs-lite
- python38Packages.imageio
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_text
- python38Packages.matplotlib
- python38Packages.nose-randomly
- python38Packages.numba
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pillow
- python38Packages.portend
- python38Packages.pyerfa
- python38Packages.pyopengl
- python38Packages.pyrr
- python38Packages.soundfile (python38Packages.pysoundfile)
- python38Packages.pytest-arraydiff
- python38Packages.pytest-black
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.pytest-httpbin
- python38Packages.pytest-mpl
- python38Packages.pytest-randomly
- python38Packages.pytest-vcr
- python38Packages.pytools
- python38Packages.qimage2ndarray
- python38Packages.reportlab
- python38Packages.shapely
- python38Packages.smart-open
- python38Packages.sounddevice
- python38Packages.spglib
- python38Packages.srsly
- python38Packages.tables
- python38Packages.tempora
- python38Packages.tifffile
- python38Packages.traits
- python38Packages.uncertainties
- python38Packages.vcrpy
- python39Packages.Rtree
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.aioresponses
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.bokeh
- python39Packages.bottleneck
- python39Packages.brotlipy
- python39Packages.colorcet
- python39Packages.construct
- python39Packages.emcee
- python39Packages.folium
- python39Packages.fsspec
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.httpbin
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.imagecodecs-lite
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.matplotlib
- python39Packages.nose-randomly
- python39Packages.numexpr
- python39Packages.numpy
- python39Packages.oauth2client
- python39Packages.pillow
- python39Packages.portend
- python39Packages.pyerfa
- python39Packages.pytest-arraydiff
- python39Packages.pytest-black
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.pytest-httpbin
- python39Packages.pytest-mpl
- python39Packages.pytest-randomly
- python39Packages.pytest-vcr
- python39Packages.pytools
- python39Packages.reportlab
- python39Packages.shapely
- python39Packages.spglib
- python39Packages.tables
- python39Packages.tempora
- python39Packages.tifffile
- python39Packages.traits
- python39Packages.uncertainties
- python39Packages.vcrpy
- qrupdate
- suitesparse (suitesparse_5_3)
- sundials

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

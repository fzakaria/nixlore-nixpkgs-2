From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Enable riscv64-linux
Date: Thu, 10 Jun 2021 00:20:15 +0000
Message-ID: <126393.c858187118@nixpkgs.nixlore.dev>
In-Reply-To: <126393@nixpkgs.nixlore.dev>
References: <126393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126393#issuecomment-858187118
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126393` at 3cc4d9bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages marked as broken and skipped:

- blastem
- cassandra_2_1
- cassandra_2_2
- curaByDagoma
- cura_stable
- displaycal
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
- rainbowstream
- scribus
- scyther
- spark
- termplay
- torchat
- winpdb
- yaxg

  6 packages failed to build:

- python38Packages.brotlipy <https://gist.github.com/e4eac6ac73d46284267c879422600602>
- python38Packages.construct <https://gist.github.com/6c3b2f3bd2c4bb69e60730eb4ac81ebc>
- python38Packages.httpbin <https://gist.github.com/dcec89149cbac84331ae4da7d0736e53>
- python38Packages.pytest-httpbin <https://gist.github.com/187db4a3bbe70e3002d3b4f2b156759c>
- python38Packages.pytest-vcr <https://gist.github.com/143dc1ac33f919469865a6bf70959987>
- python38Packages.vcrpy <https://gist.github.com/5c53404c992234776b52081f95d1ea2d>

  3243 packages skipped due to time constraints:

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

  31 packages built successfully:

- arpack
- auditBlasHook
- blas
- csdp
- lapack
- openblas
- openblasCompat
- python38Packages.bokeh
- python38Packages.boto
- python38Packages.bottleneck
- python38Packages.emcee
- python38Packages.fastprogress
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imagecodecs-lite
- python38Packages.nose-randomly
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pillow
- python38Packages.pytest-arraydiff
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.pytest-randomly
- python38Packages.pytools
- python38Packages.reportlab
- python38Packages.spglib
- python38Packages.tifffile
- python38Packages.uncertainties
- qrupdate
- suitesparse (suitesparse_5_3)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

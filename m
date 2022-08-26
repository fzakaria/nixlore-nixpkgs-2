From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: reenable stackprotector on aarch64-darwin
Date: Fri, 26 Aug 2022 04:06:55 +0000
Message-ID: <188346.c1228028663@nixpkgs.nixlore.dev>
In-Reply-To: <188346@nixpkgs.nixlore.dev>
References: <188346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188346#issuecomment-1228028663
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188346` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- librsb
- octavePackages.fem-fenics
- octavePackages.gsl
- octavePackages.level-set
- octavePackages.ocl
- octavePackages.octproj
- octavePackages.sparsersb
- octavePackages.strings
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.video
- octavePackages.vrml
- python310Packages.python-igraph
- python310Packages.scikit-tda
- python39Packages.python-igraph
- python39Packages.scikit-tda

  3 packages failed to build:

- hal-hardware-analyzer
- octavePackages.communications
- octavePackages.image

  62 packages built:

- arpack
- calculix
- gama
- igraph
- minc_widgets
- octave
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.parallel
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.windows
- octavePackages.zeromq
- python310Packages.explorerscript
- python310Packages.igraph
- python310Packages.kmapper
- python39Packages.explorerscript
- python39Packages.igraph
- python39Packages.kmapper

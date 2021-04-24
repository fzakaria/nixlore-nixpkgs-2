From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2016.1 -> 2020.2
Date: Sat, 24 Apr 2021 16:07:10 +0000
Message-ID: <120531.c826114872@nixpkgs.nixlore.dev>
In-Reply-To: <120531@nixpkgs.nixlore.dev>
References: <120531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120531#issuecomment-826114872
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120531` at a14130bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- grass
- octave-jit
- openems
- openspace
- python38Packages.geopandas
- python38Packages.osmnx
- python38Packages.pygmt
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.geopandas
- ...

  3 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/974c95c21874b17b4715d6e3a25be79e>
- python38Packages.fiona <https://gist.github.com/1e941e3e6d481c23750edf380f7e84c4>
- python39Packages.fiona <https://gist.github.com/377c809605420a23e4fea435d4f7fff5>

  29 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gama
- gplates
- librsb
- mapnik
- merkaartor
- meshlab
- minc_widgets
- mysql-workbench
- ...

  11 packages built successfully:

- gdal (python38Packages.gdal)
- gdal_2
- libLAS
- mapproxy
- python38Packages.labelbox
- python38Packages.rasterio
- worldengine-cli (python38Packages.worldengine)
- python39Packages.labelbox
- python39Packages.rasterio
- pytrainer
- qhull

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120531` at a14130bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- grass
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml
- openspace
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.geopandas
- python39Packages.osmnx

  100 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gama
- gplates
- librsb
- mapnik
- merkaartor
- meshlab
- minc_widgets
- mysql-workbench
- ...

  18 packages built successfully:

- gdal (python38Packages.gdal)
- gdal_2
- gmt
- libLAS
- mapproxy
- python38Packages.cartopy
- python38Packages.fiona
- python38Packages.labelbox
- python38Packages.pygmt
- python38Packages.rasterio
- worldengine-cli (python38Packages.worldengine)
- python39Packages.fiona
- python39Packages.labelbox
- python39Packages.pygmt
- python39Packages.rasterio
- pytrainer
- qhull
- udig

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netcdf: 4.7.4 -> 4.8.0
Date: Tue, 17 Aug 2021 23:31:59 +0000
Message-ID: <134512.c900698882@nixpkgs.nixlore.dev>
In-Reply-To: <134512@nixpkgs.nixlore.dev>
References: <134512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134512#issuecomment-900698882
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134512` at 4826412f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- grass
- python38Packages.datashader
- python38Packages.pygmt
- python39Packages.datashader
- python39Packages.pygmt
- qlandkartegt

  4 packages failed to build:

- openspace <https://gist.github.com/b57525e74b49ff1282b8133aecafd7f9>
- python39Packages.cartopy <https://gist.github.com/afd53187f733c82ebac2807b7670d042>
- python39Packages.fiona <https://gist.github.com/f8c1c5eb7b996486c94e5dc9eca15e0d>
- python39Packages.geopandas <https://gist.github.com/17ff73c8ec95df710478af8cb649fedf>

  47 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- eccodes
- ezminc
- gdal_2
- gplates
- libLAS
- mapnik
- merkaartor
- ...

  28 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- gdal (python39Packages.gdal)
- grib-api
- inormalize
- libminc
- mapproxy
- minc_tools
- minc_widgets
- mni_autoreg
- n3
- netcdf
- netcdf-mpi
- netcdfcxx4
- oobicpl
- python38Packages.boltztrap2
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134512` at 4826412f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- googleearth-pro
- grass

  1 package failed to build:

- openspace <https://gist.github.com/4ba340f4238ec31b750ee6d36333d10b>

  56 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- eccodes
- ezminc
- gdal_2
- gmt
- gplates
- libLAS
- mapnik
- ...

  35 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- gdal (python39Packages.gdal)
- grib-api
- inormalize
- libminc
- mapproxy
- minc_tools
- minc_widgets
- mni_autoreg
- n3
- ncview
- netcdf
- netcdf-mpi
- netcdfcxx4
- octavePackages.ncarray
- octavePackages.netcdf
- oobicpl
- python38Packages.boltztrap2
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer
- udig

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/netcdf/default.nix:67:3:
```
   |
67 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/pdal/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

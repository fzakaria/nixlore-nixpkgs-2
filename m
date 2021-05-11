From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: remove unnecessary python dependency
Date: Tue, 11 May 2021 21:58:27 +0000
Message-ID: <122623.c839210334@nixpkgs.nixlore.dev>
In-Reply-To: <122623@nixpkgs.nixlore.dev>
References: <122623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122623#issuecomment-839210334
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122623` at 9c85535b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- googleearth-pro
- grass
- openspace
- python38Packages.descartes
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.basemap
- python39Packages.descartes
- python39Packages.geopandas
- python39Packages.osmnx

  2 packages failed to build:

- python38Packages.imgaug <https://gist.github.com/538aae990179b796dddf94cc9bde373d>
- python39Packages.imgaug <https://gist.github.com/84eae9a3a6b734af5256a2727a5b6b0b>

  34 packages skipped due to time constraints:

- apache-airflow
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gdal_2
- gplates
- mapnik
- merkaartor
- mysql-workbench
- openorienteering-mapper
- osmscout-server
- ...

  37 packages built successfully:

- buku
- cura
- curaLulzbot
- flatcam
- gdal (python38Packages.gdal)
- geos
- gmt
- haskellPackages.hgeos
- libLAS
- libspatialite
- mapproxy
- python38Packages.aplpy
- python38Packages.basemap
- python38Packages.flask-admin
- python38Packages.geoalchemy2
- python38Packages.owslib
- python38Packages.pygmt
- python38Packages.pyosmium
- python38Packages.pyproj
- python38Packages.shapely
- python38Packages.uranium
- worldengine-cli (python38Packages.worldengine)
- python39Packages.aplpy
- python39Packages.flask-admin
- python39Packages.geoalchemy2
- python39Packages.owslib
- python39Packages.pygmt
- python39Packages.pyosmium
- python39Packages.pyproj
- python39Packages.shapely
- python39Packages.spectral-cube
- python39Packages.uranium
- pytrainer
- readosm
- spatialite_tools
- udig
- valhalla

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/geos/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122623` at 9c85535b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.descartes
- python38Packages.geopandas
- python38Packages.osmnx
- python38Packages.pygmt
- python39Packages.basemap
- python39Packages.descartes
- python39Packages.geopandas
- python39Packages.osmnx
- ...

  3 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/de789f2f8c4e29f2c8cb6ffdbbb15474>
- python38Packages.fiona <https://gist.github.com/2d096150833105ba5e685e5bbee889cd>
- python39Packages.fiona <https://gist.github.com/3bccba3b58698791b7e93e8c977e782e>

  34 packages skipped due to time constraints:

- apache-airflow
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- libLAS
- mapnik
- merkaartor
- mysql-workbench
- openorienteering-mapper
- osmscout-server
- ...

  29 packages built successfully:

- buku
- cura
- curaLulzbot
- flatcam
- gdal (python38Packages.gdal)
- gdal_2
- haskellPackages.hgeos
- libspatialite
- mapproxy
- python38Packages.aplpy
- python38Packages.basemap
- python38Packages.flask-admin
- python38Packages.geoalchemy2
- python38Packages.owslib
- python38Packages.pyproj
- python38Packages.rasterio
- python38Packages.shapely
- python38Packages.uranium
- python39Packages.aplpy
- python39Packages.flask-admin
- python39Packages.geoalchemy2
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.shapely
- python39Packages.uranium
- pytrainer
- readosm
- spatialite_tools
- valhalla

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

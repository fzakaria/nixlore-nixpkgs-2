From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 4.1.0 -> 4.2.0
Date: Wed, 23 Nov 2022 12:21:22 +0000
Message-ID: <202171.c1324979235@nixpkgs.nixlore.dev>
In-Reply-To: <202171@nixpkgs.nixlore.dev>
References: <202171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202171#issuecomment-1324979235
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202171` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- libsForQt512.gwenview
- libsForQt514.gwenview
- python310Packages.worldengine
- python39Packages.worldengine
- qgis
- qgis-ltr
- qlandkartegt
- worldengine-cli

  9 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mysql-workbench
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.cartopy
- python310Packages.rlax
- python39Packages.cartopy
- python39Packages.rlax
- t-rex

  74 packages built:

- cfitsio
- cloudcompare
- entwine
- faircamp
- gdal (python310Packages.gdal)
- gildas
- gmt
- gnuastro
- gplates
- grafana-image-renderer
- grass
- gwyddion
- haskellPackages.gi-vips
- imgproxy
- indi-full
- indilib
- joplin
- kstars
- libLAS
- libsForQt5.gwenview (libsForQt515.gwenview ,plasma5Packages.gwenview)
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- nip2
- nufraw
- nufraw-thumbnailer
- octavePackages.fits
- openorienteering-mapper
- paraview
- pdal
- phd2
- photoflow
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresql15Packages.postgis
- python310Packages.asf-search
- python310Packages.bsuite
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.plotnine
- python310Packages.pygmt
- python310Packages.python-mapnik
- python310Packages.pyvips
- python310Packages.rasterio
- python310Packages.wktutils
- python39Packages.asf-search
- python39Packages.bsuite
- python39Packages.fiona
- python39Packages.gdal
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.plotnine
- python39Packages.pygmt
- python39Packages.python-mapnik
- python39Packages.pyvips
- python39Packages.rasterio
- python39Packages.wktutils
- pytrainer
- qmapshack
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages_3_0.ruby-vips
- rubyPackages_3_1.ruby-vips
- saga
- siril
- stellarium
- stellarsolver
- sumo
- udig
- vips

The 9 failing builds fail already now on Hydra, so cfitsio is not the cause of this.

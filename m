From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.10.2 -> 3.11.0
Date: Tue, 19 Jul 2022 06:59:51 +0000
Message-ID: <181988.c1188674650@nixpkgs.nixlore.dev>
In-Reply-To: <181988@nixpkgs.nixlore.dev>
References: <181988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181988#issuecomment-1188674650
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As with the 3.10 bump, both my (not so fast) my x86 Mac and my (little bit faster) Linux box are both hanging on their nixpkgs-review so I can’t totally confirm that the full rebuild works, but they’ve both at least gotten past the pygeos and shapely packages correctly.

on my x86_64-linux computer
```
7 packages marked as broken and skipped:
python310Packages.basemap python310Packages.descartes python310Packages.worldengine python39Packages.basemap python39Packages.descartes python39Packages.worldengine worldengine-cli

63 packages failed to build:
apacheHttpdPackages.mod_tile cloudcompare gdal gdal_2 gmt gplates grass libLAS mapcache mapnik mapproxy mapserver merkaartor openorienteering-mapper osmscout-server paraview pdal pdal_2_3 perl532Packages.Tirex perl534Packages.Tirex postgresql11Packages.postgis postgresql12Packages.postgis postgresql13Packages.postgis postgresqlPackages.postgis python310Packages.asf-search python310Packages.bsuite python310Packages.cartopy python310Packages.fiona python310Packages.geopandas python310Packages.mask-rcnn python310Packages.opensfm python310Packages.osmnx python310Packages.plotnine python310Packages.pygmt python310Packages.python-mapnik python310Packages.rasterio python310Packages.rlax python310Packages.wktutils python39Packages.asf-search python39Packages.bsuite python39Packages.cartopy python39Packages.fiona python39Packages.gdal python39Packages.geopandas python39Packages.mask-rcnn python39Packages.opensfm python39Packages.osmnx python39Packages.plotnine python39Packages.pygmt python39Packages.python-mapnik python39Packages.rasterio python39Packages.rlax python39Packages.wktutils pytrainer qgis qgis-ltr qlandkartegt qmapshack saga sumo t-rex udig valhalla

33 packages built:
cura flatcam geos haskellPackages.hgeos librttopo libspatialite moonraker python310Packages.aplpy python310Packages.flask-admin python310Packages.geoalchemy2 python310Packages.imgaug python310Packages.owslib python310Packages.preprocess-cancellation python310Packages.pygeos python310Packages.pyosmium python310Packages.pyproj python310Packages.shapely python310Packages.spectral-cube python310Packages.uranium python39Packages.aplpy python39Packages.flask-admin python39Packages.geoalchemy2 python39Packages.imgaug python39Packages.owslib python39Packages.preprocess-cancellation python39Packages.pygeos python39Packages.pyosmium python39Packages.pyproj python39Packages.shapely python39Packages.spectral-cube python39Packages.uranium readosm spatialite_tools
```

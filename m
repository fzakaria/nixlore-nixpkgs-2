From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: Patch test OPEN_MAX limit assumption
Date: Wed, 10 Nov 2021 16:18:14 +0000
Message-ID: <145371.c965503880@nixpkgs.nixlore.dev>
In-Reply-To: <145371@nixpkgs.nixlore.dev>
References: <145371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145371#issuecomment-965503880
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review:

```
3 packages marked as broken and skipped:
python38Packages.pygmt python39Packages.basemap python39Packages.pygmt

23 packages failed to build:
gdal gmt gnudatalanguage gplates libLAS mapcache mapproxy mapserver merkaartor openorienteering-mapper postgis postgresql11Packages.postgis postgresql12Packages.postgis postgresql14Packages.postgis python38Packages.cartopy python38Packages.gdal python38Packages.osmnx python38Packages.worldengine python39Packages.cartopy python39Packages.osmnx python39Packages.worldengine sumo udig

17 packages built:
gdal_2 libgeotiff libspatialite octavePackages.octproj osm2pgsql proj python38Packages.basemap python38Packages.fiona python38Packages.geopandas python38Packages.owslib python38Packages.pyproj python38Packages.rasterio python39Packages.fiona python39Packages.geopandas python39Packages.owslib python39Packages.pyproj python39Packages.rasterio
```

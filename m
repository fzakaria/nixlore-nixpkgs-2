From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: 4.2.14 -> 4.2.15, fix build
Date: Fri, 16 Oct 2020 05:26:52 +0000
Message-ID: <100649.c709796418@nixpkgs.nixlore.dev>
In-Reply-To: <100649@nixpkgs.nixlore.dev>
References: <100649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100649#issuecomment-709796418
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures unrelated:
```
  ERROR: No matching distribution found for ndjson==0.3.1 (from labelbox==2.4.4)
cannot build derivation '/nix/store/1z1ljyv8n796psngsbm27a0x7frvvlfj-env.drv': 3 dependencies couldn't be built
```
```
https://github.com/NixOS/nixpkgs/pull/100649
1 package marked as broken and skipped:
openspace

3 packages failed to build:
python27Packages.labelbox python37Packages.labelbox python38Packages.labelbox

42 packages built:
cloudcompare gdal gdal_2 gmt gplates grass hdf4 libLAS mapnik merkaartor mysql-workbench openorienteering-mapper paraview pdal perl530Packages.Tirex perl532Packages.Tirex postgresqlPackages.postgis python27Packages.fiona python27Packages.gdal python27Packages.python-mapnik python27Packages.rasterio python27Packages.tilestache python37Packages.cartopy python37Packages.fiona python37Packages.gdal python37Packages.geopandas python37Packages.osmnx python37Packages.python-mapnik python37Packages.rasterio python37Packages.worldengine python38Packages.cartopy python38Packages.fiona python38Packages.geopandas python38Packages.osmnx python38Packages.python-mapnik python38Packages.rasterio worldengine-cli qgis qgis-unwrapped qlandkartegt qmapshack saga
```

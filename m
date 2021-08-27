From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Fri, 27 Aug 2021 05:56:52 +0000
Message-ID: <132852.c906945488@nixpkgs.nixlore.dev>
In-Reply-To: <132852@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#issuecomment-906945488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132852` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- grass
- openspace

  9 packages failed to build and are new build failures:

- python38Packages.cartopy: log was empty
- python38Packages.fiona: log was empty
- python38Packages.geopandas: log was empty
- python38Packages.osmnx: log was empty
- python39Packages.cartopy: log was empty
- python39Packages.fiona: log was empty
- python39Packages.geopandas: log was empty
- python39Packages.osmnx: log was empty
- saga: log was empty

32 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gdal (python39Packages.gdal)
- gmt
- gplates
- libLAS
- mapnik
- mapproxy
- merkaartor
- openorienteering-mapper
- osmscout-server
- paraview
- pdal
- perl532Packages.Tirex
- perl534Packages.Tirex
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresqlPackages.postgis (postgresql13Packages.postgis)
- python38Packages.gdal
- python38Packages.pygmt
- python38Packages.python-mapnik
- python38Packages.worldengine
- python39Packages.pygmt
- python39Packages.python-mapnik
- worldengine-cli (python39Packages.worldengine)
- pytrainer
- qgis
- qgis-unwrapped
- qlandkartegt
- qmapshack
- sumo
- udig

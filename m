From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely: fix build on darwin
Date: Tue, 29 Dec 2020 13:42:37 +0000
Message-ID: <107859.c752078939@nixpkgs.nixlore.dev>
In-Reply-To: <107859@nixpkgs.nixlore.dev>
References: <107859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107859#issuecomment-752078939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107859` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build:

- python37Packages.aplpy
- python37Packages.cartopy
- python37Packages.geopandas
- python37Packages.imgaug
- python37Packages.labelbox
- python37Packages.mask-rcnn
- python37Packages.osmnx
- python37Packages.pyosmium
- python37Packages.spectral-cube
- python38Packages.aplpy
- python38Packages.cartopy
- python38Packages.geopandas
- python38Packages.imgaug
- python38Packages.labelbox
- python38Packages.mask-rcnn
- python38Packages.osmnx
- python38Packages.pyosmium
- python38Packages.spectral-cube
- python39Packages.basemap
- python39Packages.cartopy
- python39Packages.pyosmium

  31 packages built:

- apache-airflow (python37Packages.apache-airflow)
- buku
- cura
- curaLulzbot
- flatcam
- mapproxy
- python37Packages.basemap
- python37Packages.descartes
- python37Packages.flask-admin
- python37Packages.geoalchemy2
- python37Packages.owslib
- python37Packages.pyproj
- python37Packages.shapely
- python37Packages.uranium
- python38Packages.basemap
- python38Packages.descartes
- python38Packages.flask-admin
- python38Packages.geoalchemy2
- python38Packages.owslib
- python38Packages.pyproj
- python38Packages.shapely
- python38Packages.uranium
- python39Packages.descartes
- python39Packages.flask-admin
- python39Packages.geoalchemy2
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.shapely
- python39Packages.uranium
- qgis
- qgis-unwrapped
```
builder for '/nix/store/1yqj2n5nkp1sdvs7hwazgvjbibk7nk53-python3.7-labelbox-2.4.9.drv' failed with exit code 1; last 10 log lines:
adding 'labelbox-2.4.9.dist-info/top_level.txt'
adding 'labelbox-2.4.9.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/labelbox-2.4.9/dist /build/labelbox-2.4.9
Processing ./labelbox-2.4.9-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement backports-datetime-fromisoformat==1.0.0 (from labelbox)
ERROR: No matching distribution found for backports-datetime-fromisoformat==1.0.0 
```

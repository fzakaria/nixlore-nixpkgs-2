From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.shapely: fix build
Date: Mon, 22 Feb 2021 20:02:36 +0000
Message-ID: <114027.c783637275@nixpkgs.nixlore.dev>
In-Reply-To: <114027@nixpkgs.nixlore.dev>
References: <114027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114027#issuecomment-783637275
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114027` at 05221f18 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.mask-rcnn

  15 packages failed to build:

- python37Packages.cartopy <https://gist.github.com/b1b5c1ae5399a4a206f7091886d522db>
- python37Packages.descartes <https://gist.github.com/7c2b9709ce5c096f5db2fb7f9a22ce07>
- python37Packages.geopandas <https://gist.github.com/d35b65084e4a530daf14f2edd2e389a8>
- python37Packages.osmnx <https://gist.github.com/a3653a5e9d5b1fbd790b19a673f98860>
- python38Packages.cartopy <https://gist.github.com/1628d9fd83caf7da431970bb6ee300bf>
- python38Packages.descartes <https://gist.github.com/4202f36e419f5164c358b4b90d5c2f08>
- python38Packages.geopandas <https://gist.github.com/24e1674516a5ea1334d3678f408bda29>
- python38Packages.osmnx <https://gist.github.com/f550bfb30fcf97cbc3169ee1506c11ec>
- python39Packages.aplpy <https://gist.github.com/1d18e70bed962da6b361ffc8b9384e3a>
- python39Packages.basemap <https://gist.github.com/22f21abcfe76da92ce07da2958123509>
- python39Packages.cartopy <https://gist.github.com/e600a4d94021c29736d23c3071f8e746>
- python39Packages.descartes <https://gist.github.com/3d5841f80ae202b372a5ce4f111c4bef>
- python39Packages.geopandas <https://gist.github.com/5585e1a329632d8450654872adb11ea0>
- python39Packages.osmnx <https://gist.github.com/b1d238a270d94d1d5969e193c6538aea>
- python39Packages.spectral-cube <https://gist.github.com/cb120856cc931f7eb93092b613553606>

  40 packages built:

- apache-airflow <https://gist.github.com/b2479029d17b6fbf369ace803fbb620b> (python37Packages.apache-airflow)
- buku <https://gist.github.com/258167807ece5fad0c46b6103f3ff4bd>
- cura <https://gist.github.com/8f3a8b7658e582b472d021132293aff4>
- curaLulzbot <https://gist.github.com/f7613aa328e54f64939b7d83eba59031>
- flatcam <https://gist.github.com/f27ba149400045613ef4fc1cea298427>
- mapproxy <https://gist.github.com/d7e7b72cc73f27b20df5f97122a68c1c>
- python37Packages.aplpy <https://gist.github.com/afa3faef165aab8fadfebfbe51cb5ba6>
- python37Packages.basemap <https://gist.github.com/a4a97b255b0eb6eb2b4d99555912331f>
- python37Packages.flask-admin <https://gist.github.com/da0222fb0db5b5cb16da57a26ce7b74a>
- python37Packages.geoalchemy2 <https://gist.github.com/b27cbf73ab1e69b94af4d2474f844d82>
- python37Packages.imgaug <https://gist.github.com/179088d07b563a58e6968a84445e0a93>
- python37Packages.labelbox <https://gist.github.com/a633e34b888829efefd8cc5ec453129a>
- python37Packages.mask-rcnn <https://gist.github.com/9b59cb7bc97254e9a0a9201ce1f6a3d7>
- python37Packages.owslib <https://gist.github.com/716386380f43d91dc14388f787e55cb0>
- python37Packages.pyosmium <https://gist.github.com/4d94a90d9f4c1c59dbf4500b069b20e1>
- python37Packages.pyproj <https://gist.github.com/684766de5557e5220499bfbff39a41cb>
- python37Packages.shapely <https://gist.github.com/5bfa8381958c429a54e71645ed24ea81>
- python37Packages.spectral-cube <https://gist.github.com/a127324048834f1982adcd02c643aa94>
- python37Packages.uranium <https://gist.github.com/d8c7e16b14f324b4524485a4c445cdf7>
- python38Packages.aplpy <https://gist.github.com/83602c6e46a92c17a2ef1564db599199>
- python38Packages.basemap <https://gist.github.com/b121a69c12878b5ec0c411b70e1130d0>
- python38Packages.flask-admin <https://gist.github.com/e81d4b477ebf36f686d70aa6b1c36c84>
- python38Packages.geoalchemy2 <https://gist.github.com/9ba9cc66945b160e172f0956e8a27073>
- python38Packages.imgaug <https://gist.github.com/610a67f58c2fe7dea2dbb48c4d880ded>
- python38Packages.labelbox <https://gist.github.com/342e101642d8c7e19e0f4515dd48344f>
- python38Packages.mask-rcnn <https://gist.github.com/c93b2a664358569ed8fd0cab7d506f3f>
- python38Packages.owslib <https://gist.github.com/b47c543ad1d220fd5432b0b975d639a5>
- python38Packages.pyosmium <https://gist.github.com/cbad6cc323a829d9fd011969b19985f4>
- python38Packages.pyproj <https://gist.github.com/b386dafd218075f3811be0d541a51416>
- python38Packages.shapely <https://gist.github.com/1668bdb9943bf3abfa3fbbc21a27ce00>
- python38Packages.spectral-cube <https://gist.github.com/f35c1e2e10f5a38763b9063f2fc4f092>
- python38Packages.uranium <https://gist.github.com/5fa78e6bf952cff03555d74b16d8234f>
- python39Packages.flask-admin <https://gist.github.com/24fe37d04b6efa76a87e06beaff0f4c6>
- python39Packages.geoalchemy2 <https://gist.github.com/fa401bb8975d1506177bb034abfc6165>
- python39Packages.imgaug <https://gist.github.com/cadbaefe70f9b6f10b6493303e5eccd5>
- python39Packages.owslib <https://gist.github.com/867c030762e2222691b3271d6be09f24>
- python39Packages.pyosmium <https://gist.github.com/ae6616d549dab5b2be218e31b26c4f18>
- python39Packages.pyproj <https://gist.github.com/82b13271e68954aae8bf25362b12e369>
- python39Packages.shapely <https://gist.github.com/26be0943bdeb3e461a66b92c16e165de>
- python39Packages.uranium <https://gist.github.com/40076615e88307135ae5c1b077bfb2b6>

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/python-modules/shapely/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```

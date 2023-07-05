From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.6.4 -> 3.7.0
Date: Wed, 05 Jul 2023 08:06:28 +0000
Message-ID: <239458.c1621247958@nixpkgs.nixlore.dev>
In-Reply-To: <239458@nixpkgs.nixlore.dev>
References: <239458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239458#issuecomment-1621247958
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested running following commands:

```
./result/bin/gdalinfo --formats
```

```
./result/bin/ogrinfo --formats
```

```
./result/bin/ogr2ogr -f GeoJSON /vsistdout/  ../../../osgeo/qgis/code/tests/testdata/points.shp
```

Output looks good.

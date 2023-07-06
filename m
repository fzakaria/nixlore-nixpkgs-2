From: "palmerj" <palmerj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compression support missing from GDAL GeoTIFF driver
Date: Thu, 06 Jul 2023 22:50:04 +0000
Message-ID: <238882.c1624403560@nixpkgs.nixlore.dev>
In-Reply-To: <238882@nixpkgs.nixlore.dev>
References: <238882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238882#issuecomment-1624403560
X-GitHub-Login: palmerj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI @imincik do you see it compiled in for the Geotiff driver? That Victor needs it.

```
'COMPRESS' in osgeo.gdal.GetDriverByName("GTiff").GetMetadata()['DMD_CREATIONOPTIONLIST']
```

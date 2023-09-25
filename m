From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Mon, 25 Sep 2023 06:10:57 +0000
Message-ID: <256860.c1732982492@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732982492
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/Projects/External/nixpkgs]$ python $(dirname $(dirname $(which python)))/lib/python3.10/site-packages/osgeo_utils/samples/gdallocationinfo.py -b 1 -valonly ~/Desktop/byte.tif 0 0
/nix/store/724fricy201rq29w3n0ipklrmriyxlcc-python3-3.10.12-env/lib/python3.10/site-packages/osgeo/gdal.py:324: FutureWarning: Neither gdal.UseExceptions() nor gdal.DontUseExceptions() has been explicitly called. In GDAL 4.0, exceptions will be enabled by default.
  warnings.warn(
107
```
Perplexing!

From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.3 -> 2.5.0
Date: Fri, 13 Jan 2023 23:05:41 +0000
Message-ID: <210588.c1382570629@nixpkgs.nixlore.dev>
In-Reply-To: <210588@nixpkgs.nixlore.dev>
References: <210588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210588#issuecomment-1382570629
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRASS build error is:

```
checking whether to use GDAL... yes
checking for gdal-config... /nix/store/ggjwvg9v7l4f2w3pyqbm04zclva6ib98-gdal-3.6.2/bin/gdal-config
checking whether to use libLAS... no
checking whether to use PDAL... yes
checking for pdal-config... /nix/store/9qmfn4n4iy6dii2rg99qxf5v5q0ap01a-pdal-2.5.0/bin/pdal-config
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.
```

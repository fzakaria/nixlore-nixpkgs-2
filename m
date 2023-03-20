From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.5 -> 1.3.6
Date: Mon, 20 Mar 2023 17:14:17 +0000
Message-ID: <222224.c1476631563@nixpkgs.nixlore.dev>
In-Reply-To: <222224@nixpkgs.nixlore.dev>
References: <222224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222224#issuecomment-1476631563
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual testing:

```
./result/bin/rio --show-versions
rasterio info:
  rasterio: 1.3.6
      GDAL: 3.6.3
      PROJ: 9.2.0
      GEOS: 3.11.1
 PROJ DATA: /home/imincik/.local/share/proj:/nix/store/xv3lvdxb29s9n2mqf1nc1lrn4sa62h8h-proj-9.2.0/share/proj:/nix/store/xv3lvdxb29s9n2mqf1nc1lrn4sa62h8h-proj-9.2.0/share/proj
 GDAL DATA: None

System:
    python: 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0]
executable: /nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/bin/python3.10
   machine: Linux-5.15.102-x86_64-with-glibc2.35

Python deps:
    affine: 2.4.0
     attrs: 22.2.0
   certifi: 2022.12.07
     click: 8.1.3
     cligj: 0.7.2
    cython: None
     numpy: 1.24.2
    snuggs: 1.4.7
click-plugins: None
setuptools: 67.4.0.post0
```

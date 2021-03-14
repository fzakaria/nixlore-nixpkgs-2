From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: gdal-2.4.4: 2 advisories [9.8]
Date: Sun, 14 Mar 2021 15:38:47 +0000
Message-ID: <113438.c798928486@nixpkgs.nixlore.dev>
In-Reply-To: <113438@nixpkgs.nixlore.dev>
References: <113438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113438#issuecomment-798928486
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * `gdal` is vulnerable until Version 2.4.4 (included);
  * `gdal` does not seem to have any release satisfying `2.4.4 < version < 3`;
  * `gdal_2` is still necessary to build [`fiona`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/fiona/default.nix#L4) and [`rasterio`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L7037).

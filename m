From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Rtree: fix build
Date: Sat, 13 Mar 2021 02:32:57 +0000
Message-ID: <116128.c797851858@nixpkgs.nixlore.dev>
In-Reply-To: <116128@nixpkgs.nixlore.dev>
References: <116128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116128#issuecomment-797851858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116128` at 23a1aab6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.geopandas
- python39Packages.osmnx

  3 packages built successfully:

- flatcam <https://gist.github.com/abbef7a7d7db5006b978032e32c63d91>
- python38Packages.Rtree <https://gist.github.com/19f0918be1dc4b58fb510fdeedce7b62>
- python39Packages.Rtree <https://gist.github.com/024a208fd9518131334cf9682ed11310>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/Rtree/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl21;
   |     ^
```

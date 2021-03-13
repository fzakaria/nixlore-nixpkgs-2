From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 2020.07 -> 2020.12
Date: Sat, 13 Mar 2021 21:57:10 +0000
Message-ID: <116247.c798791916@nixpkgs.nixlore.dev>
In-Reply-To: <116247@nixpkgs.nixlore.dev>
References: <116247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116247#issuecomment-798791916
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116247` at 420b9550 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- meshlab <https://gist.github.com/f5ef7fad3d6eaf75cdb4a0c27c17c330>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/meshlab/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/meshlab/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 116247` at 420b9550 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- meshlab <https://gist.github.com/0b991b7bd1cf25bee14f59975d3989f5>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/meshlab/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/meshlab/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```

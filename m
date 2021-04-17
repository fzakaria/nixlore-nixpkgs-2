From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slob: unstable-2016-11-03 -> unstable-2020-06-26
Date: Sat, 17 Apr 2021 16:47:50 +0000
Message-ID: <119724.c821852156@nixpkgs.nixlore.dev>
In-Reply-To: <119724@nixpkgs.nixlore.dev>
References: <119724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119724#issuecomment-821852156
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119724` at 999cba0f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.slob
- python39Packages.slob
- xdxf2slob

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/slob/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119724` at 999cba0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.slob
- python39Packages.slob
- xdxf2slob

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/slob/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```

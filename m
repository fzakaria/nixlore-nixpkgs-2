From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cartopy: 0.18.0 -> 0.19.0.post1
Date: Wed, 05 May 2021 10:46:36 +0000
Message-ID: <121782.c832592455@nixpkgs.nixlore.dev>
In-Reply-To: <121782@nixpkgs.nixlore.dev>
References: <121782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121782#issuecomment-832592455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121782` at 057cc7d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/b618b4f02a0cc57c4046c6845323442b>
- python39Packages.cartopy <https://gist.github.com/1282deca6332e8ef2477f2d0fd4df047>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121782` at 057cc7d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.cartopy
- python39Packages.cartopy

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```

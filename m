From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nix-prefetch-github: 4.0.3 -> 4.0.4
Date: Fri, 16 Jul 2021 11:01:39 +0000
Message-ID: <130356.c881363745@nixpkgs.nixlore.dev>
In-Reply-To: <130356@nixpkgs.nixlore.dev>
References: <130356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130356#issuecomment-881363745
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130356` at 9e756e74 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nix-prefetch-github (python38Packages.nix-prefetch-github)
- pypi2nix
- python39Packages.nix-prefetch-github

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/nix-prefetch-github/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130356` at 9e756e74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nix-prefetch-github (python38Packages.nix-prefetch-github)
- pypi2nix
- python39Packages.nix-prefetch-github

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/nix-prefetch-github/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```

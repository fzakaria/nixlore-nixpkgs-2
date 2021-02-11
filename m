From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.numpy-stl: 2.13.0 -> 2.15.1
Date: Thu, 11 Feb 2021 10:19:55 +0000
Message-ID: <112743.c777340017@nixpkgs.nixlore.dev>
In-Reply-To: <112743@nixpkgs.nixlore.dev>
References: <112743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112743#issuecomment-777340017
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112743` at 508186b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- cura <https://gist.github.com/1b1a080829e07bb4de38a5ab525b6df8>
- python37Packages.numpy-stl <https://gist.github.com/a0f59190f199dc92f417a7eb14934417>
- python38Packages.numpy-stl <https://gist.github.com/8bfa461f2b831e278351e612417e81de>
- python39Packages.numpy-stl <https://gist.github.com/c7e4d1aedc7fb45873f87ce6e3ce125a>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/numpy-stl/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```

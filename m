From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.arabic-reshaper: 2.1.1 -> 2.1.3
Date: Tue, 23 Mar 2021 18:45:26 +0000
Message-ID: <117385.c805144814@nixpkgs.nixlore.dev>
In-Reply-To: <117385@nixpkgs.nixlore.dev>
References: <117385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117385#issuecomment-805144814
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117385` at 78f22259 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.xhtml2pdf <https://gist.github.com/2cb3253c3892b48972ab38c15ee506cc>
- python39Packages.xhtml2pdf <https://gist.github.com/321e2bb4dcc74e0e102e35eae638ef46>

  2 packages built successfully:

- python38Packages.arabic-reshaper
- python39Packages.arabic-reshaper

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/arabic-reshaper/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117385` at 78f22259 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.arabic-reshaper
- python38Packages.xhtml2pdf
- python39Packages.arabic-reshaper
- python39Packages.xhtml2pdf

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/arabic-reshaper/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```

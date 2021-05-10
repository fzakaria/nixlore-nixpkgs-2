From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tablib: fix build
Date: Mon, 10 May 2021 22:05:31 +0000
Message-ID: <122489.c837414310@nixpkgs.nixlore.dev>
In-Reply-To: <122489@nixpkgs.nixlore.dev>
References: <122489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122489#issuecomment-837414310
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122489` at 0e9fcd6e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.tablib
- python39Packages.tablib

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tablib/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 122489` at 0e9fcd6e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.tablib
- python39Packages.tablib

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tablib/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```

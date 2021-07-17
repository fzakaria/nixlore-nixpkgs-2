From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blocksat-cli: init at 0.3.2
Date: Sat, 17 Jul 2021 13:49:30 +0000
Message-ID: <130454.c881902382@nixpkgs.nixlore.dev>
In-Reply-To: <130454@nixpkgs.nixlore.dev>
References: <130454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130454#issuecomment-881902382
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130454` at e76b936d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- blocksat-cli (python38Packages.blocksat-cli)
- python38Packages.pyutil
- python38Packages.zfec
- python39Packages.blocksat-cli
- python39Packages.pyutil
- python39Packages.zfec

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyutil/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `tox`.
Near pkgs/development/python-modules/blocksat-cli/default.nix:11:3:
```
   |
11 | , tox
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zfec/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 130454` at 9ffff041 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- blocksat-cli (python38Packages.blocksat-cli)
- python38Packages.pyutil
- python38Packages.zfec
- python39Packages.blocksat-cli
- python39Packages.pyutil
- python39Packages.zfec

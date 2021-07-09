From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: remove patch for file that doesn't exist
Date: Fri, 09 Jul 2021 20:38:33 +0000
Message-ID: <129786.c877443864@nixpkgs.nixlore.dev>
In-Reply-To: <129786@nixpkgs.nixlore.dev>
References: <129786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129786#issuecomment-877443864
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129786` at 59bad37f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.BTrees
- python39Packages.BTrees
- vulnix

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/btrees/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 129786` at 59bad37f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.BTrees
- python39Packages.BTrees
- vulnix

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/btrees/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```

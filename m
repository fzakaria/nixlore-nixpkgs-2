From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gssapi: 1.6.10 -> 1.6.12
Date: Sun, 28 Feb 2021 22:45:37 +0000
Message-ID: <114702.c787538425@nixpkgs.nixlore.dev>
In-Reply-To: <114702@nixpkgs.nixlore.dev>
References: <114702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114702#issuecomment-787538425
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114702` at b3ababe2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- python37Packages.aioasuswrt <https://gist.github.com/42ba550d93748491e8385d502c92f7bb>
- python37Packages.asyncssh <https://gist.github.com/068a01de8d9f3d8c358c2039fd10c30f>
- python37Packages.gssapi <https://gist.github.com/00448e13cdd5f65971fffc87097db679>
- python38Packages.aioasuswrt <https://gist.github.com/4bb8e43e35a1c3f5f235be3bf1eb4955>
- python38Packages.asyncssh <https://gist.github.com/1abac029adbf4a2851dcac4458efbf60>
- python38Packages.gssapi <https://gist.github.com/9c34de3b589247adc217d5e125513bdc>
- python39Packages.aioasuswrt <https://gist.github.com/e6ee55c3ff1acae468149c0be84e601d>
- python39Packages.asyncssh <https://gist.github.com/0df45a87607c00bc9be75062c94a9dec>
- python39Packages.gssapi <https://gist.github.com/d797c7de394d13e311046d7ac85ca8cc>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-six-1.15.0

Near pkgs/development/python-modules/gssapi/default.nix:50:3:
```
   |
50 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/gssapi/default.nix:41:3:
```
   |
41 |   propagatedBuildInputs =  [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gssapi/default.nix:74:3:
```
   |
74 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 114702` at b3ababe2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- python37Packages.aioasuswrt <https://gist.github.com/9e7271b85983caf70c023819bf5f6678>
- python37Packages.asyncssh <https://gist.github.com/850e3d3650a7c3aa1bd46e1ea886e3b2>
- python37Packages.gssapi <https://gist.github.com/271319774f2cc0e91eee68160b75b297>
- python38Packages.aioasuswrt <https://gist.github.com/29f734cd9c4433e5b77663c379ef2eec>
- python38Packages.asyncssh <https://gist.github.com/f3600978d857404af9a65b9fee6adfcb>
- python38Packages.gssapi <https://gist.github.com/0585802fd2051809a2775fd0b2517741>
- python39Packages.aioasuswrt <https://gist.github.com/0c0c48486abc8b585aaac7c9b58091c5>
- python39Packages.asyncssh <https://gist.github.com/dab78c30c1ed4697ab557a4bc5a17023>
- python39Packages.gssapi <https://gist.github.com/228e5a029a198d8f20c93db9d0a10a6d>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-six-1.15.0

Near pkgs/development/python-modules/gssapi/default.nix:50:3:
```
   |
50 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/gssapi/default.nix:41:3:
```
   |
41 |   propagatedBuildInputs =  [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gssapi/default.nix:74:3:
```
   |
74 |   meta = with lib; {
   |   ^
```

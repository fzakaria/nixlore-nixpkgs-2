From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Fri, 06 Aug 2021 23:39:40 +0000
Message-ID: <132944.c894567594@nixpkgs.nixlore.dev>
In-Reply-To: <132944@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#issuecomment-894567594
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132944` at 3ac7472e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.tubes
- python39Packages.tubes

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tubes/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Twisted-20.3.0

Near pkgs/development/python-modules/tubes/default.nix:16:3:
```
   |
16 |   checkInputs = [ twisted ];
   |   ^
```
Near pkgs/development/python-modules/tubes/default.nix:14:3:
```
   |
14 |   propagatedBuildInputs = [ characteristic six twisted ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Twisted-20.3.0

Near pkgs/development/python-modules/tubes/default.nix:16:3:
```
   |
16 |   checkInputs = [ twisted ];
   |   ^
```
Near pkgs/development/python-modules/tubes/default.nix:14:3:
```
   |
14 |   propagatedBuildInputs = [ characteristic six twisted ];
   |   ^
```
--------

Result of `nixpkgs-review pr 132944` at 3ac7472e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.tubes
- python39Packages.tubes

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Twisted-20.3.0

Near pkgs/development/python-modules/tubes/default.nix:16:3:
```
   |
16 |   checkInputs = [ twisted ];
   |   ^
```
Near pkgs/development/python-modules/tubes/default.nix:14:3:
```
   |
14 |   propagatedBuildInputs = [ characteristic six twisted ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Twisted-20.3.0

Near pkgs/development/python-modules/tubes/default.nix:16:3:
```
   |
16 |   checkInputs = [ twisted ];
   |   ^
```
Near pkgs/development/python-modules/tubes/default.nix:14:3:
```
   |
14 |   propagatedBuildInputs = [ characteristic six twisted ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tubes/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```

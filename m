From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydrus: Update and improve package
Date: Sat, 24 Jul 2021 14:47:58 +0000
Message-ID: <131298.c886063451@nixpkgs.nixlore.dev>
In-Reply-To: <131298@nixpkgs.nixlore.dev>
References: <131298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298#issuecomment-886063451
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131298` at b80d0a6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hydrus
- python38Packages.pylzma
- python39Packages.pylzma

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-nose-1.3.7

Near pkgs/applications/graphics/hydrus/default.nix:53:3:
```
   |
53 |   checkInputs = with pythonPackages; [  mock httmock nose ];
   |   ^
```
Near pkgs/applications/graphics/hydrus/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = with pythonPackages; [
   |   ^
```
--------

Result of `nixpkgs-review pr 131298` at d86082bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hydrus
- python38Packages.pylzma
- python39Packages.pylzma

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-nose-1.3.7

Near pkgs/applications/graphics/hydrus/default.nix:53:3:
```
   |
53 |   checkInputs = with pythonPackages; [ nose mock httmock ];
   |   ^
```
Near pkgs/applications/graphics/hydrus/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = with pythonPackages; [
   |   ^
```

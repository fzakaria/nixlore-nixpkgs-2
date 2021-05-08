From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.sdl2: fix sources sha256
Date: Sat, 08 May 2021 12:06:35 +0000
Message-ID: <122184.c835330464@nixpkgs.nixlore.dev>
In-Reply-To: <122184@nixpkgs.nixlore.dev>
References: <122184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122184#issuecomment-835330464
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122184` at b430155f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- idrisPackages.pacman
- idrisPackages.sdl2

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/idris-modules/build-idris-package.nix:25:5:
```
   |
25 |     meta = attrs.meta // {
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/idris-modules/build-idris-package.nix:33:3:
```
   |
33 |   buildInputs = [ idris-with-packages gmp ] ++ extraBuildInputs;
   |   ^
```
--------

Result of `nixpkgs-review pr 122184` at 9f3c0c72 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- idrisPackages.pacman
- idrisPackages.sdl2

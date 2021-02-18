From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.farbfeld: init at 2019-08-12
Date: Thu, 18 Feb 2021 12:28:10 +0000
Message-ID: <113585.c781308894@nixpkgs.nixlore.dev>
In-Reply-To: <113585@nixpkgs.nixlore.dev>
References: <113585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113585#issuecomment-781308894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113585` at d53c2068 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- gimp-with-plugins
- gimpPlugins.farbfeld <https://gist.github.com/5582f950f9482027d561c9fb6f86ac5d>
- glimpse-with-plugins
- glimpsePlugins.farbfeld <https://gist.github.com/54dea37bd3a34955d41f6786d8069e9f>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:97:5:
```
   |
97 |     meta = {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:95:5:
```
   |
95 |     installPhase = "installPlugin farbfeld";
   |     ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/applications/graphics/gimp/plugins/default.nix:5:3:
```
  |
5 | { config, lib, pkgs }:
  |   ^
```

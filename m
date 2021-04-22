From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins: add kakboard
Date: Thu, 22 Apr 2021 20:59:44 +0000
Message-ID: <120264.c825181869@nixpkgs.nixlore.dev>
In-Reply-To: <120264@nixpkgs.nixlore.dev>
References: <120264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120264#issuecomment-825181869
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120264` at 38b87acc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kakounePlugins.kakboard

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:63:5:
```
   |
63 |     meta.homepage = "https://github.com/lePerdu/kakboard/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:63:5:
```
   |
63 |     meta.homepage = "https://github.com/lePerdu/kakboard/";
   |     ^
```

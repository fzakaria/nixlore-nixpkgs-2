From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-spice: say yes to all 7z dialogs
Date: Wed, 02 Jun 2021 15:58:29 +0000
Message-ID: <125394.c853148573@nixpkgs.nixlore.dev>
In-Reply-To: <125394@nixpkgs.nixlore.dev>
References: <125394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125394#issuecomment-853148573
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125394` at 0c245a39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- win-spice

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:37:3:
```
   |
37 |   buildPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-spice/default.nix:32:3:
```
   |
32 |   name = "win-spice-0.11";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-spice/default.nix:33:3:
```
   |
33 |   version = "0.11";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:50:3:
```
   |
50 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 125394` at 0c245a39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- win-spice

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-spice/default.nix:32:3:
```
   |
32 |   name = "win-spice-0.11";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-spice/default.nix:33:3:
```
   |
33 |   version = "0.11";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:50:3:
```
   |
50 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:37:3:
```
   |
37 |   buildPhase = ''
   |   ^
```

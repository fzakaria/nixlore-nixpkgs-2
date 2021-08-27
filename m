From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Fri, 27 Aug 2021 12:41:38 +0000
Message-ID: <135894.c907173552@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#issuecomment-907173552
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135894` at 986d3750 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- haxe_3_4 <https://gist.github.com/d8106c48dda905958e462e7fedffa920>

  9 packages built successfully:

- haxe (haxe42Packages.haxe ,haxePackages.haxe ,haxe_4_2)
- haxe41Packages.haxe
- haxe41Packages.hxcpp
- haxe41Packages.hxcs
- haxe41Packages.hxjava
- haxePackages.hxnodejs_12 (haxe41Packages.hxnodejs_12)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs (haxe42Packages.hxcs)
- haxePackages.hxjava (haxe42Packages.hxjava)

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:102:7:
```
    |
102 |       meta = {
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/haxe-packages.nix:102:7:
```
    |
102 |       meta = {
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/haxe-packages.nix:101:7:
```
    |
101 |       installPhase = installLibHaxe { libname = pname; inherit version; };
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135894` at bc573f7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- haxe (haxe42Packages.haxe ,haxePackages.haxe ,haxe_4_2)
- haxe41Packages.haxe
- haxe41Packages.hxcpp
- haxe41Packages.hxcs
- haxe41Packages.hxjava
- haxePackages.hxnodejs_12 (haxe41Packages.hxnodejs_12)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs (haxe42Packages.hxcs)
- haxePackages.hxjava (haxe42Packages.hxjava)
- haxe_3_4

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/haxe-packages.nix:107:7:
```
    |
107 |       installPhase = installLibHaxe { libname = pname; inherit version; };
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:55:9:
```
   |
55 |         meta = {
   |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/haxe/default.nix:61:7:
```
   |
61 |       installPhase = ''
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/haxe-packages.nix:108:7:
```
    |
108 |       meta = {
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/haxe-packages.nix:108:7:
```
    |
108 |       meta = {
    |       ^
```

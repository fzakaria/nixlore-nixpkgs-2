From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.4.2 -> 0.5.0
Date: Sun, 28 Feb 2021 12:10:22 +0000
Message-ID: <114528.c787442392@nixpkgs.nixlore.dev>
In-Reply-To: <114528@nixpkgs.nixlore.dev>
References: <114528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114528#issuecomment-787442392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114528` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- bashup-events32
- bashup-events44
- resholve

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bashup-events32:

warning: missing-phase-hooks
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/bashup-events/generic.nix:56:3:
```
   |
56 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/bashup-events/generic.nix:48:3:
```
   |
48 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/libraries/bashup-events/generic.nix:4:3:
```
  |
4 | , callPackage
  |   ^
```
warning: unused-argument
Unused argument: `runCommand`.
Near pkgs/development/libraries/bashup-events/generic.nix:5:3:
```
  |
5 | , runCommand
  |   ^
```
bashup-events44:

warning: missing-phase-hooks
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/bashup-events/generic.nix:56:3:
```
   |
56 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/bashup-events/generic.nix:48:3:
```
   |
48 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/libraries/bashup-events/generic.nix:4:3:
```
  |
4 | , callPackage
  |   ^
```
warning: unused-argument
Unused argument: `runCommand`.
Near pkgs/development/libraries/bashup-events/generic.nix:5:3:
```
  |
5 | , runCommand
  |   ^
```

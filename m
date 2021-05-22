From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 22 May 2021 18:49:30 +0000
Message-ID: <124055.c846448886@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-846448886
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124055` at 9eb694c5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  1 package built successfully:

- plausible

  4 suggestions:

- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/servers/web-apps/plausible/default.nix:1:47:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |                                               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/web-apps/plausible/default.nix:1:8:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |        ^
```
- warning: unused-argument

Unused argument: `cacert`.
Near pkgs/servers/web-apps/plausible/default.nix:1:61:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |                                                             ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/beam-modules/mix-release.nix:77:3:
```
   |
77 |   fixupPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124055` at 9eb694c5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  1 package built successfully:

- plausible

  4 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/web-apps/plausible/default.nix:1:8:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |        ^
```
- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/servers/web-apps/plausible/default.nix:1:47:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |                                               ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/beam-modules/mix-release.nix:77:3:
```
   |
77 |   fixupPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `cacert`.
Near pkgs/servers/web-apps/plausible/default.nix:1:61:
```
  |
1 | { lib, stdenv, beamPackages, fetchFromGitHub, glibcLocales, cacert
  |                                                             ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

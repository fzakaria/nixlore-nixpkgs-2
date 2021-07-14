From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3/4: deprecate phases
Date: Wed, 14 Jul 2021 13:11:20 +0000
Message-ID: <130169.c879878994@nixpkgs.nixlore.dev>
In-Reply-To: <130169@nixpkgs.nixlore.dev>
References: <130169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130169#issuecomment-879878994
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130169` at 8056f5a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sublime4
- sublime4-dev

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/sublime/4/common.nix:109:3:
```
    |
109 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `bzip2`.
Near pkgs/applications/editors/sublime/4/common.nix:5:12:
```
  |
5 | , openssl, bzip2, bash, unzip, zip
  |            ^
```
--------

Result of `nixpkgs-review pr 130169` at 8056f5a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- sublime3 (sublime3Packages.sublime3)
- sublime3-dev (sublime3Packages.sublime3-dev)
- sublime4
- sublime4-dev

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/sublime/4/common.nix:109:3:
```
    |
109 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `bzip2`.
Near pkgs/applications/editors/sublime/4/common.nix:5:12:
```
  |
5 | , openssl, bzip2, bash, unzip, zip
  |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/sublime/3/common.nix:117:3:
```
    |
117 |   installPhase = ''
    |   ^
```

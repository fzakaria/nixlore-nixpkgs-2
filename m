From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sat, 22 May 2021 19:29:20 +0000
Message-ID: <124057.c846453349@nixpkgs.nixlore.dev>
In-Reply-To: <124057@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#issuecomment-846453349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124057` at 6a3d82e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sublime4
- sublime4-dev

  2 suggestions:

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

Near pkgs/applications/editors/sublime/4/common.nix:109:3:
```
    |
109 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 124057` at 6a3d82e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sublime4
- sublime4-dev

  2 suggestions:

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

Near pkgs/applications/editors/sublime/4/common.nix:109:3:
```
    |
109 |   installPhase = ''
    |   ^
```

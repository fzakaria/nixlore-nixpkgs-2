From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreelec-dvb-firmware: init at 1.4.2
Date: Mon, 10 May 2021 16:21:34 +0000
Message-ID: <122463.c836914246@nixpkgs.nixlore.dev>
In-Reply-To: <122463@nixpkgs.nixlore.dev>
References: <122463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122463#issuecomment-836914246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122463` at b2d81c4c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libreelec-dvb-firmware

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:4:3:
```
  |
4 |   name = "libreelec-dvb-firmware";
  |   ^
```
Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:5:3:
```
  |
5 |   version = "1.4.2";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:14:3:
```
   |
14 |   buildPhase = "";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122463` at b2d81c4c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libreelec-dvb-firmware

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:14:3:
```
   |
14 |   buildPhase = "";
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:4:3:
```
  |
4 |   name = "libreelec-dvb-firmware";
  |   ^
```
Near pkgs/os-specific/linux/firmware/libreelec-dvb-firmware/default.nix:5:3:
```
  |
5 |   version = "1.4.2";
  |   ^
```

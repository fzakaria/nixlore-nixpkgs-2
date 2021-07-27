From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openelec-dvb-firmware: remove phases
Date: Tue, 27 Jul 2021 01:57:32 +0000
Message-ID: <131595.c887148516@nixpkgs.nixlore.dev>
In-Reply-To: <131595@nixpkgs.nixlore.dev>
References: <131595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131595#issuecomment-887148516
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131595` at ff73fa58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openelec-dvb-firmware

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/openelec-dvb-firmware/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/openelec-dvb-firmware/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131595` at b545f2dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openelec-dvb-firmware

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/openelec-dvb-firmware/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```

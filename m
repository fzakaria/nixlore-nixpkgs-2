From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdx-license-list-data: 3.11 -> 3.12
Date: Thu, 18 Mar 2021 11:46:43 +0000
Message-ID: <116729.c801858085@nixpkgs.nixlore.dev>
In-Reply-To: <116729@nixpkgs.nixlore.dev>
References: <116729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116729#issuecomment-801858085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116729` at 2d053326 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- esphome <https://gist.github.com/6b975cc35caea6a33c00250fb6510102>
- platformio
- spdx-license-list-data <https://gist.github.com/7482c2155b2a419419ed04730266a0b4>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/misc/spdx-license-list-data/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/spdx-license-list-data/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```

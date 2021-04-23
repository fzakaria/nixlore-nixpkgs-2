From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabnine: update and fix binaries availability
Date: Fri, 23 Apr 2021 11:56:15 +0000
Message-ID: <120329.c825607306@nixpkgs.nixlore.dev>
In-Reply-To: <120329@nixpkgs.nixlore.dev>
References: <120329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120329#issuecomment-825607306
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120329` at 5324ef34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- tabnine
- vimPlugins.compe-tabnine
- vimPlugins.completion-tabnine

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/tabnine/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/tabnine/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```

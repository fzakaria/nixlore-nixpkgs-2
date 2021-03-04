From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autocutsel: 0.10.0 -> 0.10.1
Date: Thu, 04 Mar 2021 12:43:37 +0000
Message-ID: <115070.c790590870@nixpkgs.nixlore.dev>
In-Reply-To: <115070@nixpkgs.nixlore.dev>
References: <115070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115070#issuecomment-790590870
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115070` at eb2ce06d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- autocutsel <https://gist.github.com/aa299319c9c287849f9b5ddb7e8f8d76>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/autocutsel/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/autocutsel/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```

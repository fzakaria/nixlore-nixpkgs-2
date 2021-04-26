From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glsurf: build with ocaml 4.05
Date: Mon, 26 Apr 2021 23:37:02 +0000
Message-ID: <120799.c827207963@nixpkgs.nixlore.dev>
In-Reply-To: <120799@nixpkgs.nixlore.dev>
References: <120799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120799#issuecomment-827207963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120799` at fcc9f2ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- glsurf

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '+camlp4' doesn't match anything in file 'src/Makefile'
Near pkgs/applications/science/math/glsurf/default.nix:48:0:
```
   |
48 |     description = "A program to draw implicit surfaces and curves";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/math/glsurf/default.nix:46:3:
```
   |
46 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/math/glsurf/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: Add pkgconfig file
Date: Mon, 14 Jun 2021 10:20:42 +0000
Message-ID: <126818.c860573028@nixpkgs.nixlore.dev>
In-Reply-To: <126818@nixpkgs.nixlore.dev>
References: <126818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126818#issuecomment-860573028
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126818` at 2ba327bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- duktape
- edbrowse
- gerbera
- openrct2

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/duktape/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'g++' doesn't match anything in file 'Makefile.sharedlibrary'
Near pkgs/development/interpreters/duktape/default.nix:36:0:
```
   |
36 |     description = "An embeddable Javascript engine, with a focus on portability and compact footprint";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/duktape/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'g++' doesn't match anything in file 'Makefile.cmdline'
Near pkgs/development/interpreters/duktape/default.nix:36:0:
```
   |
36 |     description = "An embeddable Javascript engine, with a focus on portability and compact footprint";
   | ^
```
--------

Result of `nixpkgs-review pr 126818` at 2ba327bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- duktape
- edbrowse
- gerbera
- openrct2

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'g++' doesn't match anything in file 'Makefile.sharedlibrary'
Near pkgs/development/interpreters/duktape/default.nix:36:0:
```
   |
36 |     description = "An embeddable Javascript engine, with a focus on portability and compact footprint";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'g++' doesn't match anything in file 'Makefile.cmdline'
Near pkgs/development/interpreters/duktape/default.nix:36:0:
```
   |
36 |     description = "An embeddable Javascript engine, with a focus on portability and compact footprint";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/duktape/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/duktape/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```

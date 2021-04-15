From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wcslib: 7.5 -> 7.6
Date: Thu, 15 Apr 2021 02:51:46 +0000
Message-ID: <119504.c820018763@nixpkgs.nixlore.dev>
In-Reply-To: <119504@nixpkgs.nixlore.dev>
References: <119504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119504#issuecomment-820018763
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119504` at 73551c28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- kstars
- siril
- stellarsolver
- wcslib

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '2775' doesn't match anything in file 'C/GNUmakefile'
Near pkgs/development/libraries/science/astronomy/wcslib/default.nix:23:0:
```
   |
23 |     description = "World Coordinate System library for astronomy";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/science/astronomy/wcslib/default.nix:12:3:
```
   |
12 |   buildInputs = [ flex ];
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '2775' doesn't match anything in file 'GNUmakefile'
Near pkgs/development/libraries/science/astronomy/wcslib/default.nix:23:0:
```
   |
23 |     description = "World Coordinate System library for astronomy";
   | ^
```
--------

Result of `nixpkgs-review pr 119504` at 73551c28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- kstars

  1 package built successfully:

- wcslib

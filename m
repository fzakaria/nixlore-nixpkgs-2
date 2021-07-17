From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runningx: deprecate phases
Date: Sat, 17 Jul 2021 19:50:25 +0000
Message-ID: <130478.c881951382@nixpkgs.nixlore.dev>
In-Reply-To: <130478@nixpkgs.nixlore.dev>
References: <130478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130478#issuecomment-881951382
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130478` at a80435da run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- runningx

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/X11/runningx/default.nix:18:3:
```
   |
18 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/runningx/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130478` at a80435da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- runningx

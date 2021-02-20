From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacevim: fix #110407
Date: Sat, 20 Feb 2021 11:26:18 +0000
Message-ID: <113762.c782610079@nixpkgs.nixlore.dev>
In-Reply-To: <113762@nixpkgs.nixlore.dev>
References: <113762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113762#issuecomment-782610079
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113762` at b76056ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spacevim <https://gist.github.com/5461646efd03e80dbcbc2c46e2ac4a04>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/spacevim/default.nix:35:15:
```
   |
35 |   patches = [ ./helptags.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/spacevim/default.nix:30:3:
```
   |
30 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/spacevim/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113762` at b76056ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spacevim <https://gist.github.com/633a1e531a4f62508f8dd27a9cdf73f1>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/spacevim/default.nix:35:15:
```
   |
35 |   patches = [ ./helptags.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/spacevim/default.nix:30:3:
```
   |
30 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/spacevim/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```

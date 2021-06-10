From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-2-tod1-vfs0090: init at 0.8.5
Date: Thu, 10 Jun 2021 05:32:10 +0000
Message-ID: <126403.c858316410@nixpkgs.nixlore.dev>
In-Reply-To: <126403@nixpkgs.nixlore.dev>
References: <126403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126403#issuecomment-858316410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126403` at a75c6664 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libfprint-2-tod1-vfs0900

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```

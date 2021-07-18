From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sync: Wrap both binaries
Date: Sun, 18 Jul 2021 07:39:34 +0000
Message-ID: <130515.c882014359@nixpkgs.nixlore.dev>
In-Reply-To: <130515@nixpkgs.nixlore.dev>
References: <130515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130515#issuecomment-882014359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130515` at 633993ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- git-sync

  2 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:31:3:
```
   |
31 |   fixupPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130515` at 633993ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- git-sync

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:31:3:
```
   |
31 |   fixupPhase = ''
   |   ^
```

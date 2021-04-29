From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan2: 2.17.3 -> 2.18.0
Date: Thu, 29 Apr 2021 15:14:25 +0000
Message-ID: <121164.c829323873@nixpkgs.nixlore.dev>
In-Reply-To: <121164@nixpkgs.nixlore.dev>
References: <121164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121164#issuecomment-829323873
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121164` at d4c033a2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- neopg
- tlspool

  5 packages built successfully:

- biboumi
- botan2
- corectrl
- kea
- softhsm

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/libraries/botan/generic.nix:30:3:
```
   |
30 |   configurePhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 121164` at d4c033a2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- neopg

  5 packages built successfully:

- biboumi
- botan2
- corectrl
- kea
- softhsm

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_josm:_17702_=E2=86=92_17833?=
Date: Wed, 28 Apr 2021 15:37:38 +0000
Message-ID: <121038.c828557247@nixpkgs.nixlore.dev>
In-Reply-To: <121038@nixpkgs.nixlore.dev>
References: <121038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121038#issuecomment-828557247
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121038` at 8afd4951 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/josm/default.nix:29:3:
```
   |
29 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 121038` at 8afd4951 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm

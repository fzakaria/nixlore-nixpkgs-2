From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yabridge,_yabridgectl:_3.1.0_=E2=86=92_3.2.0?=
Date: Tue, 04 May 2021 17:02:15 +0000
Message-ID: <121715.c832097266@nixpkgs.nixlore.dev>
In-Reply-To: <121715@nixpkgs.nixlore.dev>
References: <121715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121715#issuecomment-832097266
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121715` at 01ec0514 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- yabridge
- yabridgectl

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/audio/yabridge/default.nix:121:3:
```
    |
121 |   installPhase = ''
    |   ^
```

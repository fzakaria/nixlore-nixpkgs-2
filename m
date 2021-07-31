From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.05]_scalafmt:_2.6.4_?= =?utf-8?q?=E2=86=92_2.7.5?=
Date: Sat, 31 Jul 2021 07:41:53 +0000
Message-ID: <132193.c890306658@nixpkgs.nixlore.dev>
In-Reply-To: <132193@nixpkgs.nixlore.dev>
References: <132193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132193#issuecomment-890306658
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132193` at 6b26ddb5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- scalafmt

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/scalafmt/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/scalafmt/default.nix:34:3:
```
   |
34 |   checkPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sbt-extras:_2021-02-04_=E2=86=92_2021-02-24?=
Date: Thu, 25 Feb 2021 19:50:35 +0000
Message-ID: <114396.c786158166@nixpkgs.nixlore.dev>
In-Reply-To: <114396@nixpkgs.nixlore.dev>
References: <114396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114396#issuecomment-786158166
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114396` at 0b1942a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbt-extras <https://gist.github.com/a9ef79dbb4e966dc7f657890085252d4>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt-extras/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114396` at 0b1942a4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbt-extras <https://gist.github.com/fb5b0c005d61e401305059c4f0d1b66d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt-extras/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```

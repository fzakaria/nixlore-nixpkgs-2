From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sbt-extras:_2021-03-01_=E2=86=92_2021-03-03?=
Date: Thu, 04 Mar 2021 17:16:49 +0000
Message-ID: <115094.c790782655@nixpkgs.nixlore.dev>
In-Reply-To: <115094@nixpkgs.nixlore.dev>
References: <115094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115094#issuecomment-790782655
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115094` at 3b2240fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbt-extras <https://gist.github.com/7eaed5541a344239bc13e69c64f9d4ec>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt-extras/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```

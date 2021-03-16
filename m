From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_josm:_17428_=E2=86=92_17560?=
Date: Tue, 16 Mar 2021 07:33:51 +0000
Message-ID: <116500.c800027023@nixpkgs.nixlore.dev>
In-Reply-To: <116500@nixpkgs.nixlore.dev>
References: <116500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116500#issuecomment-800027023
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116500` at c55fc614 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm <https://gist.github.com/cbe130dd91d111575752ed8c7b851fb3>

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

Result of `nixpkgs-review pr 116500` at c55fc614 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm <https://gist.github.com/438f005eaf2e821a91b87a682e421e43>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/josm/default.nix:29:3:
```
   |
29 |   installPhase =
   |   ^
```

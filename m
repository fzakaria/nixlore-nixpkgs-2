From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: 4.2.3 -> 4.2.6
Date: Wed, 18 Aug 2021 03:08:21 +0000
Message-ID: <134438.c900778174@nixpkgs.nixlore.dev>
In-Reply-To: <134438@nixpkgs.nixlore.dev>
References: <134438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134438#issuecomment-900778174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134438` at 0ae7a901 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdfsam-basic

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/pdfsam-basic/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/pdfsam-basic/default.nix:45:7:
```
   |
45 |       license = licenses.agpl3;
   |       ^
```
--------

Result of `nixpkgs-review pr 134438` at 0ae7a901 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdfsam-basic

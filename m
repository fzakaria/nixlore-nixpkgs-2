From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf: 2.0.43 -> 2.0.103
Date: Wed, 02 Jun 2021 02:23:48 +0000
Message-ID: <125315.c852662427@nixpkgs.nixlore.dev>
In-Reply-To: <125315@nixpkgs.nixlore.dev>
References: <125315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125315#issuecomment-852662427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125315` at a40975a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- polar-bookshelf

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/polar-bookshelf/default.nix:121:5:
```
    |
121 |     license = lib.licenses.gpl3;
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/polar-bookshelf/default.nix:98:3:
```
   |
98 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125315` at 30a285bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- polar-bookshelf

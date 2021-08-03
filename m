From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dictu: init at 0.19.0
Date: Tue, 03 Aug 2021 17:20:08 +0000
Message-ID: <132540.c892022808@nixpkgs.nixlore.dev>
In-Reply-To: <132540@nixpkgs.nixlore.dev>
References: <132540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132540#issuecomment-892022808
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132540` at a5f39bde run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dictu

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook postCheck`.

Near pkgs/development/compilers/dictu/default.nix:65:3:
```
   |
65 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/dictu/default.nix:70:3:
```
   |
70 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132540` at a5f39bde run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dictu

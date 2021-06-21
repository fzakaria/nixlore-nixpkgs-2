From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagelol: 0.2 -> unstable-2021-03-27
Date: Mon, 21 Jun 2021 03:33:54 +0000
Message-ID: <127603.c864699411@nixpkgs.nixlore.dev>
In-Reply-To: <127603@nixpkgs.nixlore.dev>
References: <127603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127603#issuecomment-864699411
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127603` at 0980037d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- imagelol

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/imagelol/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 127603` at 0980037d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- imagelol

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/imagelol/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacpack: init at 1.36
Date: Sun, 07 Mar 2021 20:48:35 +0000
Message-ID: <115357.c792350087@nixpkgs.nixlore.dev>
In-Reply-To: <115357@nixpkgs.nixlore.dev>
References: <115357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115357#issuecomment-792350087
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115357` at 5d4d049a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hacpack <https://gist.github.com/a66c0234c3765f2904ef2dcf7e98df05>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/hacpack/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115357` at 5d4d049a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hacpack <https://gist.github.com/14e8d8ccab15e64ccdabac4beee6f366>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/hacpack/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 1.7.1 -> 1.8.0
Date: Fri, 05 Mar 2021 07:14:08 +0000
Message-ID: <115165.c791209838@nixpkgs.nixlore.dev>
In-Reply-To: <115165@nixpkgs.nixlore.dev>
References: <115165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115165#issuecomment-791209838
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115165` at 11d25969 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libtorch-bin <https://gist.github.com/cfa691975ccfe64a3dec400e399962c3>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/libtorch/bin.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```

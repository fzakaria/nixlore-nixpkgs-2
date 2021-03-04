From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.18 -> 1.20
Date: Thu, 04 Mar 2021 15:03:54 +0000
Message-ID: <115086.c790682676@nixpkgs.nixlore.dev>
In-Reply-To: <115086@nixpkgs.nixlore.dev>
References: <115086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115086#issuecomment-790682676
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115086` at 2d518dd7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- disfetch <https://gist.github.com/573c9b0db1294d0c61199d812009b095>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/disfetch/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```

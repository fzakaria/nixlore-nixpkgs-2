From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: 3.6.0.745 -> 3.9.0.2465
Date: Mon, 01 Mar 2021 07:33:56 +0000
Message-ID: <114727.c787724121@nixpkgs.nixlore.dev>
In-Reply-To: <114727@nixpkgs.nixlore.dev>
References: <114727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114727#issuecomment-787724121
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114727` at fba127b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- urserver <https://gist.github.com/72fea6394aa34a33142cb893a73ffa6b>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/urserver/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```

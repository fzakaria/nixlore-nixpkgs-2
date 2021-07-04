From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sun, 04 Jul 2021 00:11:10 +0000
Message-ID: <129176.c873488439@nixpkgs.nixlore.dev>
In-Reply-To: <129176@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#issuecomment-873488439
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129176` at 1ec4bacc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- beam-book

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/beam-book/default.nix:82:3:
```
   |
82 |   installPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] rott: init at 1.1.2
Date: Fri, 30 Jul 2021 17:14:42 +0000
Message-ID: <132088.c890036481@nixpkgs.nixlore.dev>
In-Reply-To: <132088@nixpkgs.nixlore.dev>
References: <132088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132088#issuecomment-890036481
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132088` at 10320a35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- rott-shareware

  1 package built successfully:

- rott

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/games/rott/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132088` at 10320a35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- rott

  1 package built successfully:

- rott-shareware

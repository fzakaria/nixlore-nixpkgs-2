From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvimpager: 0.9 -> 0.10
Date: Mon, 07 Jun 2021 01:25:13 +0000
Message-ID: <126027.c855514010@nixpkgs.nixlore.dev>
In-Reply-To: <126027@nixpkgs.nixlore.dev>
References: <126027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126027#issuecomment-855514010
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126027` at 5175b549 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nvimpager

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/nvimpager/default.nix:34:3:
```
   |
34 |   checkPhase = ''script -c "busted --lpath './?.lua' test"'';
   |   ^
```
--------

Result of `nixpkgs-review pr 126027` at 5175b549 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nvimpager

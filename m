From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_oh-my-zsh:_2021-03-01_=E2=86=92_2021-03-08?=
Date: Mon, 08 Mar 2021 17:15:19 +0000
Message-ID: <115429.c792914608@nixpkgs.nixlore.dev>
In-Reply-To: <115429@nixpkgs.nixlore.dev>
References: <115429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115429#issuecomment-792914608
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115429` at 711e0341 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/528255f4a9f76203433636e5e4dbe2c2>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/oh-my-zsh/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115429` at 711e0341 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/8d9602a644715f16c0fc494f2c9a5fc5>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/oh-my-zsh/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-prezto: unstable-2021-01-19 -> unstable-2021-06-02
Date: Sun, 06 Jun 2021 10:36:11 +0000
Message-ID: <125931.c855376513@nixpkgs.nixlore.dev>
In-Reply-To: <125931@nixpkgs.nixlore.dev>
References: <125931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125931#issuecomment-855376513
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125931` at 8c5d416c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zsh-prezto

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-prezto/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125931` at 8c5d416c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zsh-prezto

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-prezto/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```

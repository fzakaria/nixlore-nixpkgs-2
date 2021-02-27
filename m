From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: unstable-2021-01-24 -> unstable-2021-02-14
Date: Sat, 27 Feb 2021 05:22:52 +0000
Message-ID: <114529.c787008544@nixpkgs.nixlore.dev>
In-Reply-To: <114529@nixpkgs.nixlore.dev>
References: <114529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114529#issuecomment-787008544
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114529` at 36b8a95d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-fzf-tab <https://gist.github.com/e2ab821f4c06e49c2d105ba9da0cb8c1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-fzf-tab/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114529` at 36b8a95d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-fzf-tab <https://gist.github.com/ab62f39b20794345329efb9083e6225a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-fzf-tab/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```

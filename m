From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-prezto: make zshrc aware of where zsh-prezto is installed
Date: Tue, 09 Feb 2021 02:05:12 +0000
Message-ID: <112448.c775599814@nixpkgs.nixlore.dev>
In-Reply-To: <112448@nixpkgs.nixlore.dev>
References: <112448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112448#issuecomment-775599814
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112448` at ae0e8673 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-prezto <https://gist.github.com/3e72297729ed144d62badf3da30b488d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-prezto/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```

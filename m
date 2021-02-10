From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-autopair: init at 1.0
Date: Wed, 10 Feb 2021 15:40:46 +0000
Message-ID: <112661.c776800516@nixpkgs.nixlore.dev>
In-Reply-To: <112661@nixpkgs.nixlore.dev>
References: <112661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112661#issuecomment-776800516
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112661` at cfb6e6a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-autopair <https://gist.github.com/aefb05a714bb72b815354511f7c26fc6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-autopair/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```

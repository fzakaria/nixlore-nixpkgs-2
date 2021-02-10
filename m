From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-autopair: init at 1.0
Date: Wed, 10 Feb 2021 15:40:49 +0000
Message-ID: <112661.c776800567@nixpkgs.nixlore.dev>
In-Reply-To: <112661@nixpkgs.nixlore.dev>
References: <112661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112661#issuecomment-776800567
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112661` at cfb6e6a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-autopair <https://gist.github.com/94ea15b01392932cebe8c4c4c603f853>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-autopair/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```

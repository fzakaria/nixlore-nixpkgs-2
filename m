From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-system-clipboard: init at 0.7.0
Date: Thu, 11 Feb 2021 17:54:43 +0000
Message-ID: <112796.c777677218@nixpkgs.nixlore.dev>
In-Reply-To: <112796@nixpkgs.nixlore.dev>
References: <112796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112796#issuecomment-777677218
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112796` at 5f6dd106 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-system-clipboard <https://gist.github.com/0d87d960a9ab354004ef02d2769e967e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-system-clipboard/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```

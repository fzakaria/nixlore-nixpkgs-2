From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-prompt: 1.17.1 -> 1.17.2
Date: Wed, 15 Sep 2021 01:20:35 +0000
Message-ID: <137902.c919623554@nixpkgs.nixlore.dev>
In-Reply-To: <137902@nixpkgs.nixlore.dev>
References: <137902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137902#issuecomment-919623554
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137902` at 82367d85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pure-prompt

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/pure-prompt/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137902` at 82367d85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pure-prompt

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/pure-prompt/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```

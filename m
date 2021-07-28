From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.5 -> 2.6
Date: Wed, 28 Jul 2021 17:18:03 +0000
Message-ID: <131788.c888481719@nixpkgs.nixlore.dev>
In-Reply-To: <131788@nixpkgs.nixlore.dev>
References: <131788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131788#issuecomment-888481719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131788` at 666c2058 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ledger2beancount

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/ledger2beancount/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```

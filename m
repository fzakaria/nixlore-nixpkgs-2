From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memtest86-efi: 8.3 -> 8.4
Date: Wed, 10 Feb 2021 18:40:35 +0000
Message-ID: <112668.c776925347@nixpkgs.nixlore.dev>
In-Reply-To: <112668@nixpkgs.nixlore.dev>
References: <112668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112668#issuecomment-776925347
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112668` at 62802f05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- memtest86-efi <https://gist.github.com/5206ad6b63b1ed1a0316d0f3ee6ba5cd>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/memtest86-efi/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```

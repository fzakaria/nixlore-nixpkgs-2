From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktlint: 0.40.0 -> 0.41.0
Date: Wed, 17 Mar 2021 14:21:14 +0000
Message-ID: <116627.c801120795@nixpkgs.nixlore.dev>
In-Reply-To: <116627@nixpkgs.nixlore.dev>
References: <116627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116627#issuecomment-801120795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116627` at 2307e48b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ktlint <https://gist.github.com/372a40a9af7ee65c11b0f2dabcd93198>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ktlint/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```

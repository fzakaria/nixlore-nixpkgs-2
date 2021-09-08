From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canta-theme: 2021-07-06 -> 2021-09-08
Date: Wed, 08 Sep 2021 17:19:45 +0000
Message-ID: <137097.c915424774@nixpkgs.nixlore.dev>
In-Reply-To: <137097@nixpkgs.nixlore.dev>
References: <137097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137097#issuecomment-915424774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137097` at 21ddf57f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- canta-theme

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/canta/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137097` at 21ddf57f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- canta-theme

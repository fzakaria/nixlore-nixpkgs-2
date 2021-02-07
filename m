From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reckon: 0.6.0 -> 0.7.1
Date: Sun, 07 Feb 2021 12:00:56 +0000
Message-ID: <112292.c774662725@nixpkgs.nixlore.dev>
In-Reply-To: <112292@nixpkgs.nixlore.dev>
References: <112292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112292#issuecomment-774662725
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112292` at e3c67f05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- reckon <https://gist.github.com/5f1b35696dccde5bcb393de87d574327>

  1 warning produced:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/reckon/default.nix:11:3:
```
   |
11 |   installPhase = let
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergo: 4.0.0 -> 4.0.7
Date: Sun, 28 Feb 2021 11:53:58 +0000
Message-ID: <114646.c787440295@nixpkgs.nixlore.dev>
In-Reply-To: <114646@nixpkgs.nixlore.dev>
References: <114646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114646#issuecomment-787440295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114646` at 36b2c1ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ergo <https://gist.github.com/c5932f7e0500fd1e2132e5673ddf8e2d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/ergo/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```

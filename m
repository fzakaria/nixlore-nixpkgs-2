From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.1.5 -> 0.1.6
Date: Sat, 13 Feb 2021 07:47:51 +0000
Message-ID: <112975.c778578721@nixpkgs.nixlore.dev>
In-Reply-To: <112975@nixpkgs.nixlore.dev>
References: <112975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112975#issuecomment-778578721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112975` at 9ef6f190 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- boundary <https://gist.github.com/acaf9d64667e038f396be66a41923f1c>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/boundary/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```

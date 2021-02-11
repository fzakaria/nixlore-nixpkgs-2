From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cht-sh: fix unstableGitUpdater call, unstable-2020-08-06 -> unstable-2021-01-31
Date: Thu, 11 Feb 2021 15:29:27 +0000
Message-ID: <112782.c777577627@nixpkgs.nixlore.dev>
In-Reply-To: <112782@nixpkgs.nixlore.dev>
References: <112782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112782#issuecomment-777577627
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112782` at f090b476 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cht-sh <https://gist.github.com/dd01fa375b6032199ab1e75364363db1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/cht.sh/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```

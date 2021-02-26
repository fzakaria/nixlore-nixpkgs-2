From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.13.8 -> 0.14.0
Date: Fri, 26 Feb 2021 06:17:32 +0000
Message-ID: <114435.c786438580@nixpkgs.nixlore.dev>
In-Reply-To: <114435@nixpkgs.nixlore.dev>
References: <114435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114435#issuecomment-786438580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114435` at 4fb330d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- pulp <https://gist.github.com/a052fc184c62bef6d44e4bd1f6d12ff8>
- purescript <https://gist.github.com/3114b294f45d7ce9e60e3983d2ae541a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/purescript/purescript/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```

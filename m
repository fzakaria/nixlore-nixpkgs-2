From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: unstable-2021-01-31 -> unstable-2021-04-25
Date: Mon, 21 Jun 2021 20:58:05 +0000
Message-ID: <127670.c865339086@nixpkgs.nixlore.dev>
In-Reply-To: <127670@nixpkgs.nixlore.dev>
References: <127670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127670#issuecomment-865339086
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127670` at 69c7472c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cht-sh

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/cht.sh/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```

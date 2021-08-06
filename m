From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitterBootstrap: 5.0.2 -> 5.1.0
Date: Fri, 06 Aug 2021 12:13:57 +0000
Message-ID: <132886.c894218501@nixpkgs.nixlore.dev>
In-Reply-To: <132886@nixpkgs.nixlore.dev>
References: <132886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132886#issuecomment-894218501
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132886` at c1879f75 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- twitterBootstrap

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/web/twitter-bootstrap/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/web/twitter-bootstrap/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```

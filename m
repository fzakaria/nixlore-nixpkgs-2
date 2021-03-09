From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subgit: 3.3.10 -> 3.3.11
Date: Tue, 09 Mar 2021 19:27:51 +0000
Message-ID: <115593.c794343727@nixpkgs.nixlore.dev>
In-Reply-To: <115593@nixpkgs.nixlore.dev>
References: <115593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115593#issuecomment-794343727
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115593` at 8833988d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- subgit <https://gist.github.com/84378cff5d4896845c19bc71e5d9b327>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-and-tools/subgit/default.nix:6:3:
```
  |
6 |   meta = {
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/subgit/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```

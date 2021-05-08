From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo: 2.13.1 -> 2.14.5
Date: Sat, 08 May 2021 03:32:29 +0000
Message-ID: <122145.c835047763@nixpkgs.nixlore.dev>
In-Reply-To: <122145@nixpkgs.nixlore.dev>
References: <122145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122145#issuecomment-835047763
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122145` at 8f755641 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitRepo

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/version-management/git-repo/default.nix:16:15:
```
   |
16 |   patches = [ ./import-ssl-module.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-repo/default.nix:48:5:
```
   |
48 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-repo/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122145` at 8f755641 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitRepo

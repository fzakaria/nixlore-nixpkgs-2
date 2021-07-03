From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 0.5.0 -> 0.6.3
Date: Sat, 03 Jul 2021 18:51:36 +0000
Message-ID: <129140.c873453602@nixpkgs.nixlore.dev>
In-Reply-To: <129140@nixpkgs.nixlore.dev>
References: <129140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129140#issuecomment-873453602
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129140` at 147ea738 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cramjam
- python38Packages.datashader
- python38Packages.fastparquet
- python39Packages.cramjam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/cramjam/default.nix:37:15:
```
   |
37 |   patches = [ ./Cargo.lock.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 129140` at 147ea738 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.datashader

  3 packages built successfully:

- python38Packages.cramjam
- python38Packages.fastparquet
- python39Packages.cramjam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/cramjam/default.nix:37:15:
```
   |
37 |   patches = [ ./Cargo.lock.patch ];
   |               ^
```

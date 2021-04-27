From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] phpPackages.composer: 1.10.8 -> 1.10.22, 2.0.12 -> 2.0.13
Date: Tue, 27 Apr 2021 14:22:59 +0000
Message-ID: <120869.c827646594@nixpkgs.nixlore.dev>
In-Reply-To: <120869@nixpkgs.nixlore.dev>
References: <120869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120869#issuecomment-827646594
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120869` at 191651a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- adminer
- php73Packages.composer
- php73Packages.composer2
- php73Packages.php-parallel-lint
- phpPackages.composer (php74Packages.composer)
- phpPackages.composer2 (php74Packages.composer2)
- phpPackages.php-parallel-lint (php74Packages.php-parallel-lint)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/top-level/php-packages.nix:998:11:
```
    |
998 |           (fetchpatch {
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/top-level/php-packages.nix:427:9:
```
    |
427 |         (pkgs.writeText "php-couchbase.patch" ''
    |         ^
```
--------

Result of `nixpkgs-review pr 120869` at 191651a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- adminer

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] phpPackages.composer2: 2.0.13 -> 2.0.14
Date: Tue, 08 Jun 2021 14:00:24 +0000
Message-ID: <126204.c856794469@nixpkgs.nixlore.dev>
In-Reply-To: <126204@nixpkgs.nixlore.dev>
References: <126204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126204#issuecomment-856794469
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126204` at 7b027395 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- php73Packages.composer2
- phpPackages.composer2 (php74Packages.composer2)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:427:9:
```
    |
427 |         (pkgs.writeText "php-couchbase.patch" ''
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:998:11:
```
    |
998 |           (fetchpatch {
    |           ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] phpPackages.composer2: 2.0.0 -> 2.0.12
Date: Thu, 22 Apr 2021 07:19:34 +0000
Message-ID: <120158.c824604369@nixpkgs.nixlore.dev>
In-Reply-To: <120158@nixpkgs.nixlore.dev>
References: <120158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120158#issuecomment-824604369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120158` at 57678465 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- php73Packages.composer2
- phpPackages.composer2 (php74Packages.composer2)

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/top-level/php-packages.nix:994:11:
```
    |
994 |           (fetchpatch {
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/top-level/php-packages.nix:423:9:
```
    |
423 |         (pkgs.writeText "php-couchbase.patch" ''
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:101:7:
```
    |
101 |       installPhase = ''
    |       ^
```

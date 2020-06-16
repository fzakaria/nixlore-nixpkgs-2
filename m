From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Tue, 16 Jun 2020 07:31:08 +0000
Message-ID: <89245.c644587469@nixpkgs.nixlore.dev>
In-Reply-To: <89245@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#issuecomment-644587469
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this is a regression:
```
builder for '/nix/store/g959q8d44jds9vz6jmxvknvqasbspmb5-agda-prelude-compat-2.6.0.drv' failed with exit code 1; last 10 log lines:
    /build/source/src/Builtin/Reflection.agda:113,21-24
    /build/source/src/Builtin/Reflection.agda:118,16-23
    /build/source/src/Builtin/Reflection.agda:124,17-20
    /build/source/src/Builtin/Reflection.agda:128,16-23
    /build/source/src/Builtin/Reflection.agda:224,44-45
    /build/source/src/Builtin/Reflection.agda:227,44-45
    /build/source/src/Builtin/Reflection.agda:236,44-45
    /build/source/src/Builtin/Reflection.agda:239,44-45
  when scope checking the declaration
    open import Builtin.Reflection
builder for '/nix/store/61z839518w39acsyplahb0ikm3qjhsvy-iowa-stdlib-1.5.0.drv' failed with exit code 2; last 10 log lines:
  agda  -v 0 negation.agda
  agda  -v 0 neq.agda
  agda  -v 0 nat-thms.agda
  agda  -v 0 braun-tree.agda
  /build/source/braun-tree.agda:34,1-50,75
  Termination checking failed for the following functions:
    bt-replace-min
  Problematic calls:
    bt-replace-min A _<A_ a
    (bt-node a' (bt-node x l r u) bt-empty (injmake: *** [Makefile:35: braun-tree.agdai] Error 1
cannot build derivation '/nix/store/7kikqifn9n2x7a699irg9mzjcw07c5f3-env.drv': 2 dependencies couldn't be built
[4 built (2 failed), 166 copied (4111.6 MiB), 321.3 MiB DL]
error: build of '/nix/store/7kikqifn9n2x7a699irg9mzjcw07c5f3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/89245
2 packages failed to build:
agdaPackages.agda-prelude agdaPackages.iowa-stdlib

2 packages built:
agdaPackages.cubical agdaPackages.standard-library
```

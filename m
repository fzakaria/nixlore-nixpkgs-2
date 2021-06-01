From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 8.0 -> 8.1
Date: Tue, 01 Jun 2021 21:27:46 +0000
Message-ID: <125283.c852457262@nixpkgs.nixlore.dev>
In-Reply-To: <125283@nixpkgs.nixlore.dev>
References: <125283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125283#issuecomment-852457262
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125283` at 2377c7ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- racket
- racket-minimal

  36 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
--------

Result of `nixpkgs-review pr 125283` at 2377c7ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluxus <https://gist.github.com/7cb4d2751ffd85e56342cc723c20a2b0>

  2 packages built successfully:

- racket
- racket-minimal

  36 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Fri, 16 Jul 2021 16:27:28 +0000
Message-ID: <130359.c881570605@nixpkgs.nixlore.dev>
In-Reply-To: <130359@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#issuecomment-881570605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130359` at a992db24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- avogadro2
- avogadrolibs
- libmsym
- mmtf-cpp
- molequeue

--------

Result of `nixpkgs-review pr 130359` at a992db24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- avogadro2
- avogadrolibs
- libmsym
- mmtf-cpp
- molequeue

  1 suggestion:

- warning: unused-argument

Unused argument: `doxygen`.
Near pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix:1:60:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cmake, zlib, eigen, libGL, doxygen, spglib
  |                                                            ^
```

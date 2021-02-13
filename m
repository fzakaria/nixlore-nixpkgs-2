From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owl-lisp: 0.1.23 -> 0.2
Date: Sat, 13 Feb 2021 01:48:28 +0000
Message-ID: <112958.c778542491@nixpkgs.nixlore.dev>
In-Reply-To: <112958@nixpkgs.nixlore.dev>
References: <112958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112958#issuecomment-778542491
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112958` at 2197c952 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- owl-lisp <https://gist.github.com/3a0f63ae8d650cb0c2084d040be786a1>

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/owl-lisp/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitLab, coreutils, which }:
  |                                 ^
```

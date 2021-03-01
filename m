From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-criterion: init at 1.0.0
Date: Mon, 01 Mar 2021 07:56:16 +0000
Message-ID: <114728.c787738297@nixpkgs.nixlore.dev>
In-Reply-To: <114728@nixpkgs.nixlore.dev>
References: <114728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114728#issuecomment-787738297
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114728` at 7124cd24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cargo-criterion <https://gist.github.com/281cceea9ece898cdc73ec30020b2848>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/rust/cargo-criterion/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform }:
  |        ^
```
--------

Result of `nixpkgs-review pr 114728` at 7124cd24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cargo-criterion <https://gist.github.com/570c1bda31f40223df38aa3ac193e349>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/rust/cargo-criterion/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform }:
  |        ^
```

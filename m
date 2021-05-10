From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: 1.2.4 -> 1.2.5
Date: Mon, 10 May 2021 16:13:58 +0000
Message-ID: <122462.c836903377@nixpkgs.nixlore.dev>
In-Reply-To: <122462@nixpkgs.nixlore.dev>
References: <122462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122462#issuecomment-836903377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122462` at abb91754 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nix-direnv

  1 suggestion:

- warning: unused-argument

Unused argument: `nix`.
Near pkgs/tools/misc/nix-direnv/default.nix:1:42:
```
  |
1 | { lib, stdenv, fetchFromGitHub, gnugrep, nix, nixFlakes }:
  |                                          ^
```
--------

Result of `nixpkgs-review pr 122462` at abb91754 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nix-direnv

  1 suggestion:

- warning: unused-argument

Unused argument: `nix`.
Near pkgs/tools/misc/nix-direnv/default.nix:1:42:
```
  |
1 | { lib, stdenv, fetchFromGitHub, gnugrep, nix, nixFlakes }:
  |                                          ^
```

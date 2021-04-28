From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shticker-book-unwritten: fix broken cargoSha256; add libXcursor
Date: Wed, 28 Apr 2021 05:13:15 +0000
Message-ID: <120968.c828149112@nixpkgs.nixlore.dev>
In-Reply-To: <120968@nixpkgs.nixlore.dev>
References: <120968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120968#issuecomment-828149112
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120968` at 8db3f963 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- shticker-book-unwritten

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenvNoCC`.
Near pkgs/games/shticker-book-unwritten/default.nix:1:38:
```
  |
1 | { buildFHSUserEnv, callPackage, lib, stdenvNoCC }:
  |                                      ^
```

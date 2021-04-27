From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soldat-unstable: unstable-2021-02-09 -> unstable-2021-04-27
Date: Tue, 27 Apr 2021 10:46:00 +0000
Message-ID: <120838.c827507719@nixpkgs.nixlore.dev>
In-Reply-To: <120838@nixpkgs.nixlore.dev>
References: <120838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120838#issuecomment-827507719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120838` at 88b7b5b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- soldat-unstable

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/soldat-unstable/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, fpc, zip, makeWrapper
  |                                 ^
```

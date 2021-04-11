From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mediawiki: 1.35.1 -> 1.35.2
Date: Sun, 11 Apr 2021 08:19:07 +0000
Message-ID: <119104.c817269188@nixpkgs.nixlore.dev>
In-Reply-To: <119104@nixpkgs.nixlore.dev>
References: <119104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119104#issuecomment-817269188
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119104` at 86866b5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mediawiki

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/servers/web-apps/mediawiki/default.nix:1:21:
```
  |
1 | { stdenv, fetchurl, makeWrapper, writeText }:
  |                     ^
```
--------

Result of `nixpkgs-review pr 119104` at 86866b5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mediawiki

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/servers/web-apps/mediawiki/default.nix:1:21:
```
  |
1 | { stdenv, fetchurl, makeWrapper, writeText }:
  |                     ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hikari: 2.3.1 -> 2.3.2
Date: Sat, 24 Jul 2021 14:58:42 +0000
Message-ID: <131302.c886064809@nixpkgs.nixlore.dev>
In-Reply-To: <131302@nixpkgs.nixlore.dev>
References: <131302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131302#issuecomment-886064809
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131302` at 2c7fc12b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hikari

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/window-managers/hikari/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchzip, fetchpatch,
  |                          ^
```
--------

Result of `nixpkgs-review pr 131302` at 2c7fc12b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hikari

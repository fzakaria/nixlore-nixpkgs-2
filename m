From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Fri, 23 Apr 2021 15:13:59 +0000
Message-ID: <120341.c825727238@nixpkgs.nixlore.dev>
In-Reply-To: <120341@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#issuecomment-825727238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120341` at 91c75455 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stm32cubemx

  1 suggestion:

- warning: unused-argument

Unused argument: `requireFile`.
Near pkgs/development/tools/misc/stm32cubemx/default.nix:1:16:
```
  |
1 | { lib, stdenv, requireFile, makeDesktopItem, icoutils, fdupes, imagemagick, jre, fetchzip }:
  |                ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handlr: init at 0.5.0
Date: Thu, 18 Mar 2021 22:29:02 +0000
Message-ID: <116790.c802351456@nixpkgs.nixlore.dev>
In-Reply-To: <116790@nixpkgs.nixlore.dev>
References: <116790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116790#issuecomment-802351456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116790` at ee8b120d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- handlr <https://gist.github.com/ddd790c30862c3d6159719a3fdfdcc9d>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/handlr/default.nix:1:8:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub }:
  |        ^
```

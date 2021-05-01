From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: remove unnecessary patch
Date: Sat, 01 May 2021 19:03:49 +0000
Message-ID: <120760.rc624551245@nixpkgs.nixlore.dev>
In-Reply-To: <120760.rc624544769@nixpkgs.nixlore.dev>
References: <120760@nixpkgs.nixlore.dev> <120760.rc624544769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120760#discussion_r624551245
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
>      sha256 = "15r2456g0mlq2q7gh2z52vl6zv6y0z8sdchrs80kg4idqd8sm8fd";
>    };
>  
> -  patches = lib.optional (!stdenv.cc.isClang) ./clang.patch;

Of course I meant: applying this with clang actually breaks the build.

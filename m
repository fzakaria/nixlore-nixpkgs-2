From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL: Support pkg-config in sdl.m4
Date: Sat, 15 Oct 2022 15:41:59 +0000
Message-ID: <195981.rc996321745@nixpkgs.nixlore.dev>
In-Reply-To: <195981.rc995984027@nixpkgs.nixlore.dev>
References: <195981@nixpkgs.nixlore.dev> <195981.rc995984027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195981#discussion_r996321745
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
> @@ -109,6 +109,17 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/libsdl-org/SDL-1.2/commit/d7e00208738a0bc6af302723fe64908ac35b777b.patch";
>        sha256 = "sha256-fuxXsqZW94/C8CKu9LakppCU4zHupj66O2MngQ4BO9o=";
>      })
> +    # pkg-config support in in sdl.m4.
> +	  # Using unofficial mirror because git import issue:

This patch (https://github.com/spurious/SDL-mirror/commit/c7ec74595965a872d077a0e20377cbdb0c0e694f.patch) adds `pkg-config` support in `sdl.m4`.

There's a typo in the comment, that should be "`pkg-config` support is in sdl.m4".

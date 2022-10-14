From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL: Support pkg-config in sdl.m4
Date: Fri, 14 Oct 2022 17:31:43 +0000
Message-ID: <195981.rc995984027@nixpkgs.nixlore.dev>
In-Reply-To: <195981.patch.92ac54a29476@nixpkgs.nixlore.dev>
References: <195981@nixpkgs.nixlore.dev> <195981.patch.92ac54a29476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195981#discussion_r995984027
X-GitHub-Login: lovesegfault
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

What does this mean?

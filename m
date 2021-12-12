From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.6 -> 4.8
Date: Sun, 12 Dec 2021 21:48:56 +0000
Message-ID: <150356.rc767332570@nixpkgs.nixlore.dev>
In-Reply-To: <150356.patch.c1bd62d1e0a7@nixpkgs.nixlore.dev>
References: <150356@nixpkgs.nixlore.dev> <150356.patch.c1bd62d1e0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150356#discussion_r767332570
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -56,6 +47,8 @@ stdenv.mkDerivation rec {
>    # glib-2.62 deprecations
>    NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
>  
> +  patches = [ ./0001-changes.patch ];

I would add comment documenting why this patch is needed. I think the info you wrote to PR description would be sufficient.

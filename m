From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Wed, 22 Mar 2023 02:51:16 +0000
Message-ID: <220751.rc1144177086@nixpkgs.nixlore.dev>
In-Reply-To: <220751.patch.bd8b42504713@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev> <220751.patch.bd8b42504713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#discussion_r1144177086
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -74,6 +75,28 @@ stdenv.mkDerivation rec {
>      ./0003-remove-valgrind.patch
>      # this patch makes gnucash exec the Finance::Quote helpers directly
>      ./0004-exec-fq-helpers.patch
> +    # the next two patches fix compilation with gcc 13 and glib > 2.76

Also no longer two patches :-)

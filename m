From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf: fix build on NetBSD
Date: Mon, 26 Jul 2021 21:00:22 +0000
Message-ID: <126076.rc676941054@nixpkgs.nixlore.dev>
In-Reply-To: <126076.patch.1319137435b8@nixpkgs.nixlore.dev>
References: <126076@nixpkgs.nixlore.dev> <126076.patch.1319137435b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126076#discussion_r676941054
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv
> -, fetchurl, autoreconfHook, gettext
> +, fetchurl, autoreconfHook, gettext, netbsd
>  }:
>  
>  # Note: this package is used for bootstrapping fetchurl, and thus

I wonder, can we use fetchcvs if we are to bootstrap fetchurl (natively) on NetBSD later? In any case, this doesn't matter presently at least…

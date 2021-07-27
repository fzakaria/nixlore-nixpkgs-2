From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf: fix build on NetBSD
Date: Tue, 27 Jul 2021 08:26:40 +0000
Message-ID: <126076.rc677232498@nixpkgs.nixlore.dev>
In-Reply-To: <126076.rc676941054@nixpkgs.nixlore.dev>
References: <126076@nixpkgs.nixlore.dev> <126076.rc676941054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126076#discussion_r677232498
X-GitHub-Login: alyssais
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

Yeah.  I would still like to switch to `fetchurl` with the NetBSD release tarballs instead of CVS.  Don't remember what stopped me last time I looked into it.

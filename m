From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Wed, 09 Jun 2021 15:00:29 +0000
Message-ID: <126372.rc648398769@nixpkgs.nixlore.dev>
In-Reply-To: <126372.patch.6c48964a0de5@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev> <126372.patch.6c48964a0de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#discussion_r648398769
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -71,7 +76,8 @@ lib.makeScope newScope (self: with self; {
>    }) {};
>  
>    fontadobe100dpi = callPackage ({ stdenv, pkg-config, fetchurl, bdftopcf, fontutil, mkfontscale }: stdenv.mkDerivation {
> -    name = "font-adobe-100dpi-1.0.3";
> +    pname = "font-adobe";
> +    version = "100dpi-1.0.3";

@grahamc please check if this is wanted. there are now multiple packages named `font-adobe`, but with dfferent versions

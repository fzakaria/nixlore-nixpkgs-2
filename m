From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfbgraph: 0.2.3 -> 0.2.4
Date: Mon, 10 Aug 2020 11:10:42 +0000
Message-ID: <95048.rc467833225@nixpkgs.nixlore.dev>
In-Reply-To: <95048.patch.1f2a7c326d32@nixpkgs.nixlore.dev>
References: <95048@nixpkgs.nixlore.dev> <95048.patch.1f2a7c326d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95048#discussion_r467833225
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfbgraph/default.nix b/pkgs/development/libraries/gfbgraph/default.nix
> @@ -1,23 +1,35 @@
> [...]
> +, gtk-doc, pkgs, autoreconfHook }:
>  
>  stdenv.mkDerivation rec {
>    pname = "gfbgraph";
> -  version = "0.2.3";
> +  version = "0.2.4";
>  
> -  outputs = [ "out" "dev" "devdoc" ];

This will remove the documentation. We probably need other dependencies (`docbook-xsl-nons` and maybe some DTDs) now that they did not include prebuilt documentation in the tarball.

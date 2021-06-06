From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fix: 20130611 -> 20201120
Date: Sun, 06 Jun 2021 08:52:35 +0000
Message-ID: <125809.rc646099397@nixpkgs.nixlore.dev>
In-Reply-To: <125809.rc646073089@nixpkgs.nixlore.dev>
References: <125809@nixpkgs.nixlore.dev> <125809.rc646073089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125809#discussion_r646099397
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fix/default.nix b/pkgs/development/ocaml-modules/fix/default.nix
> @@ -2,12 +2,13 @@
> [...]
> -  name = "ocaml-fix-20130611";
> +  pname = "fix";
> +  version = "20201120";
>  
>    src = fetchurl {
> -    url = "http://gallium.inria.fr/~fpottier/fix/fix-20130611.tar.gz";
> +    url = "https://gitlab.inria.fr/fpottier/fix/-/archive/${version}/archive.tar.gz";
>      sha256 = "1phlqcs1nb93x9cf0w0hnq2ck4dmn71zm4mxf60w96vb9yb9qzp0";

Unforgivable. Sorry. I'm still trying to understand how this happened. O.o

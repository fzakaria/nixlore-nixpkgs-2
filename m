From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Tue, 08 Feb 2022 01:38:09 +0000
Message-ID: <146234.rc801198611@nixpkgs.nixlore.dev>
In-Reply-To: <146234.rc780725044@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.rc780725044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r801198611
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  # swigf = swig.overrideDerivation (old: {
> +  #   configureFlags = old.configureFlags ++ [
> +  #     "--enable-forth"
> +  #   ];
> +  # });
> +  bootForth = callPackage ./boot-forth.nix { };
> +
> +in stdenv.mkDerivation {

done

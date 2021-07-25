From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 23:20:40 +0000
Message-ID: <131493.rc676216570@nixpkgs.nixlore.dev>
In-Reply-To: <131493.rc676210308@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev> <131493.rc676210308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#discussion_r676216570
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/polymake/default.nix b/pkgs/applications/science/math/polymake/default.nix
> @@ -1,27 +1,34 @@
> [...]
> +    # jReality."
> +    url = "https://polymake.org/lib/exe/fetch.php/download/polymake-${version}-minimal.tar.bz2";
> +    sha256 = "sha256-2nF5F2xznI77pl2TslrxA8HLpw4fmzVnPOM8N3kOwJE=";
>    };
>  
>    buildInputs = [
> -    libxml2 libxslt readline perl gmp mpfr boost
> +    perl gmp mpfr flint boost

Good question! I don't really know, is there any easy way I can do a cross-compilation test?

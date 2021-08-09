From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Mon, 09 Aug 2021 00:09:10 +0000
Message-ID: <131493.rc684849732@nixpkgs.nixlore.dev>
In-Reply-To: <131493.rc682618728@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev> <131493.rc682618728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#discussion_r684849732
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/polymake/default.nix b/pkgs/applications/science/math/polymake/default.nix
> @@ -1,27 +1,32 @@
> [...]
> -, ant, openjdk
> +, ninja, ant, openjdk
>  , perlPackages
>  , makeWrapper
>  }:
>  
> +# polymake compiles its own version of sympol and atint because we
> +# don't have those packages. other missing optional dependencies:

Sure, I will try to package those as soon as I have some free time to do so. Thanks for merging!

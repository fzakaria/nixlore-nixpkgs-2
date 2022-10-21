From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 12:18:20 +0000
Message-ID: <186112.rc1001720628@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1001720628
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    meta = {
> +      description = "A column-oriented storage and secondary indexing library";
> +      homepage = "https://github.com/manticoresoftware/columnar/";
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.all;
> +    };
> +  };
> +  stemmer = stdenv.mkDerivation {

couldn't we package the latest version of libstemmer? it is probably already packaged but i see development continued on github

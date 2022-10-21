From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 15:44:14 +0000
Message-ID: <186112.rc1001941722@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1001720628@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1001720628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1001941722
X-GitHub-Login: jdelStrother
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

Yeah, when I first wrote this PR I was downloading the exact versions used in manticoresearch's makefiles, but I'll try using the pre-existing libstemmer.

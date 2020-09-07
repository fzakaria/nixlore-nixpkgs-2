From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blis: init at 0.7.0
Date: Mon, 07 Sep 2020 17:29:57 +0000
Message-ID: <97137.rc484530220@nixpkgs.nixlore.dev>
In-Reply-To: <97137.rc483836115@nixpkgs.nixlore.dev>
References: <97137@nixpkgs.nixlore.dev> <97137.rc483836115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97137#discussion_r484530220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blis/default.nix b/pkgs/development/libraries/science/math/blis/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [
> +    "--enable-cblas"
> +    "--blas-int-size=${blasIntSize}"
> +  ] ++ stdenv.lib.optionals withOpenMP [ "--enable-threading=openmp" ]
> +    ++ [ withArchitecture ];

okay

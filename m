From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_hop:_2.5.1_=E2=86=92_3.3.0?=
Date: Tue, 22 Sep 2020 05:39:16 +0000
Message-ID: <97887.rc492484196@nixpkgs.nixlore.dev>
In-Reply-To: <97887.rc491705372@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev> <97887.rc491705372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887#discussion_r492484196
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
> @@ -1,17 +1,28 @@
> [...]
> +  ;
> +
>    propagatedBuildInputs = [ gmp ];
>  
>    preConfigure =
> +    # For libuv on darwin
> +    '' export LIBTOOLIZE=libtoolize
> +    '' +

Done. Thanks.

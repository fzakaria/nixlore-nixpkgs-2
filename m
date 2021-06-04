From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.41.1
Date: Fri, 04 Jun 2021 16:02:54 +0000
Message-ID: <125432.rc645686991@nixpkgs.nixlore.dev>
In-Reply-To: <125432.rc645391795@nixpkgs.nixlore.dev>
References: <125432@nixpkgs.nixlore.dev> <125432.rc645391795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125432#discussion_r645686991
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,32 +24,31 @@ stdenv.mkDerivation (rec {
> [...]
>      })
>    ];
>  
>    postUnpack = ''
>      mkdir -p source/build/build_libs/gbenchmark-prefix/src
>      tar -C source/build/build_libs/gbenchmark-prefix/src -zxvf "$ponygbenchmark"
> -    mv source/build/build_libs/gbenchmark-prefix/src/benchmark-1.5.0 \
> +    mv source/build/build_libs/gbenchmark-prefix/src/benchmark-1.5.2 \

this no longer exists

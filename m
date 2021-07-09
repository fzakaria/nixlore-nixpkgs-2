From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: Add zstd support
Date: Fri, 09 Jul 2021 09:43:51 +0000
Message-ID: <129520.rc666820906@nixpkgs.nixlore.dev>
In-Reply-To: <129520.rc666117655@nixpkgs.nixlore.dev>
References: <129520@nixpkgs.nixlore.dev> <129520.rc666117655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129520#discussion_r666820906
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkg-config python3 ];
>  
> -  buildInputs = [ zlib openssl ];
> +  buildInputs = [ zlib zstd openssl ];
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";

Well, it's not part of this diff, so I certainly appreciate that it doesn't invite foisting random chores on me :grin: Thank you for elaborating though.

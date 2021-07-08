From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: Add zstd support
Date: Thu, 08 Jul 2021 22:48:16 +0000
Message-ID: <129520.rc666564228@nixpkgs.nixlore.dev>
In-Reply-To: <129520.rc666117655@nixpkgs.nixlore.dev>
References: <129520@nixpkgs.nixlore.dev> <129520.rc666117655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129520#discussion_r666564228
X-GitHub-Login: SuperSandro2000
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

I have no clue but if you don't know thats okay, too.

From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: Add zstd support
Date: Fri, 09 Jul 2021 06:21:19 +0000
Message-ID: <129520.rc666700024@nixpkgs.nixlore.dev>
In-Reply-To: <129520.rc666117655@nixpkgs.nixlore.dev>
References: <129520@nixpkgs.nixlore.dev> <129520.rc666117655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129520#discussion_r666700024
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

To elaborate, I am not aware of any files that need patching and I was surprised that you seemed to think some did without explaining your reasoning. :stuck_out_tongue_closed_eyes:

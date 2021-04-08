From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Thu, 08 Apr 2021 19:04:52 +0000
Message-ID: <118819.rc610013104@nixpkgs.nixlore.dev>
In-Reply-To: <118819.rc609879752@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.rc609879752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r610013104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -27,8 +27,8 @@ rustPlatform.buildRustPackage rec {
>  
>    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
>  
> -  # OPENSSL_NO_VENDOR - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
> -  OPENSSL_NO_VENDOR = 1;
> +  # OPENSSL_STATIC - If set, the crate will statically link to OpenSSL rather than dynamically link.
> +  OPENSSL_STATIC = 1;

Can you change it back to not statically linking?

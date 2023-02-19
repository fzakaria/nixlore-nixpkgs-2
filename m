From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Sun, 19 Feb 2023 21:47:11 +0000
Message-ID: <216422.rc1111327561@nixpkgs.nixlore.dev>
In-Reply-To: <216422.rc1110227734@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev> <216422.rc1110227734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#discussion_r1111327561
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -20,15 +20,16 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config ];
>  
>    buildInputs = [
>      boost180
>      db62
>      libevent
>      libsodium
> +    tl-expected

Fixed in 83f85a7

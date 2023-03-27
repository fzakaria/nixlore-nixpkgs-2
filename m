From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Mon, 27 Mar 2023 17:46:30 +0000
Message-ID: <219388.rc1149599475@nixpkgs.nixlore.dev>
In-Reply-To: <219388.rc1149547288@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.rc1149547288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1149599475
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -26,13 +35,13 @@ stdenv.mkDerivation rec {
> [...]
> +    gtk3
> +    openssl_1_1
>      pcsclite
>    ];
>  
>    runtimeDependencies = [
> -    openssl
> +    openssl_1_1

Good questions. The docs imply it _should_ be supported, but in practice it very much does not function. Getting a closed-source binary blob, unfortunately, it's difficult to dig further.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Tue, 28 Mar 2023 13:12:51 +0000
Message-ID: <219388.rc1150591415@nixpkgs.nixlore.dev>
In-Reply-To: <219388.rc1149547288@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.rc1149547288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1150591415
X-GitHub-Login: RaitoBezarius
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

Got it! Keep in mind that https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/ :).

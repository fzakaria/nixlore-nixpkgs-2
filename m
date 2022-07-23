From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lottieconverter: 0.1.1 -> 0.2
Date: Sat, 23 Jul 2022 13:32:50 +0000
Message-ID: <182555.rc928124223@nixpkgs.nixlore.dev>
In-Reply-To: <182555.rc928124011@nixpkgs.nixlore.dev>
References: <182555@nixpkgs.nixlore.dev> <182555.rc928124011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182555#discussion_r928124223
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lottieconverter/default.nix b/pkgs/tools/misc/lottieconverter/default.nix
> @@ -1,34 +1,42 @@
> [...]
> +, libpng
> +, rlottie
> +, giflib
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "LottieConverter";

Maybe nix-env or others would depend on pname?

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lottieconverter: 0.1.1 -> 0.2
Date: Sat, 23 Jul 2022 13:31:06 +0000
Message-ID: <182555.rc928124011@nixpkgs.nixlore.dev>
In-Reply-To: <182555.patch.2e1845a7458f@nixpkgs.nixlore.dev>
References: <182555@nixpkgs.nixlore.dev> <182555.patch.2e1845a7458f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182555#discussion_r928124011
X-GitHub-Login: jian-lin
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

The pname attribute [must not](https://nixos.org/manual/nixpkgs/unstable/#chap-conventions) contain uppercase letters. Not sure if it is a breaking change.

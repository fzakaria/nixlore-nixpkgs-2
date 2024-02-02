From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zing: init at 24.03.0.0
Date: Fri, 02 Feb 2024 10:37:25 +0000
Message-ID: <256354.rc1475874432@nixpkgs.nixlore.dev>
In-Reply-To: <256354.rc1475073204@nixpkgs.nixlore.dev>
References: <256354@nixpkgs.nixlore.dev> <256354.rc1475073204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256354#discussion_r1475874432
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zing/default.nix b/pkgs/development/compilers/zing/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, setJavaClassPath
> +, stdenv
> +, stdenvNoCC
> +, xorg
> +, zlib
> +,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

yup, thanks for pointing out :)

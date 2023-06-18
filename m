From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 18:45:35 +0000
Message-ID: <238303.rc1233358948@nixpkgs.nixlore.dev>
In-Reply-To: <238303.rc1233326008@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.rc1233326008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233358948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -1,23 +1,31 @@
> [...]
>  , ninja
>  , python3
>  , stdenv
>  , testers
> +, xvfb-run
>  }:
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

`finalAttrs` is the newer and better method.

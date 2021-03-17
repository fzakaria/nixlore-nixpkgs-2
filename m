From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xa: fix typo in derivation
Date: Wed, 17 Mar 2021 19:43:11 +0000
Message-ID: <116611.rc596330178@nixpkgs.nixlore.dev>
In-Reply-To: <116611.patch.d5f718876af8@nixpkgs.nixlore.dev>
References: <116611@nixpkgs.nixlore.dev> <116611.patch.d5f718876af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116611#discussion_r596330178
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
> @@ -15,13 +15,12 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    postPatch = ''
> -    substitueInPlace \
> +    substituteInPlace Makefile \

Why to change the Makefile positioning as argument here?

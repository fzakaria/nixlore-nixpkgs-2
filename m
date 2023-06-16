From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrcodegen: fix on darwin
Date: Fri, 16 Jun 2023 22:26:00 +0000
Message-ID: <237795.rc1232842277@nixpkgs.nixlore.dev>
In-Reply-To: <237795.rc1230180704@nixpkgs.nixlore.dev>
References: <237795@nixpkgs.nixlore.dev> <237795.rc1230180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237795#discussion_r1232842277
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrcodegen/default.nix b/pkgs/development/libraries/qrcodegen/default.nix
> @@ -14,9 +14,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-aci5SFBRNRrSub4XVJ2luHNZ2pAUegjgQ6pD9kpkaTY=";
>    };
>  
> -  preBuild = ''
> -    cd c/
> -  '';
> +  sourceRoot = "source/c";

AFAIK it's the "proper" way to say "I am not building from the root of the repo" :shrug:

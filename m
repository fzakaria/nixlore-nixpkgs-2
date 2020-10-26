From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] treewide: mark broken for 20.09
Date: Mon, 26 Oct 2020 04:51:01 +0000
Message-ID: <101736.rc511718644@nixpkgs.nixlore.dev>
In-Reply-To: <101736.rc511716722@nixpkgs.nixlore.dev>
References: <101736@nixpkgs.nixlore.dev> <101736.rc511716722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101736#discussion_r511718644
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -636,7 +636,8 @@ stdenv.mkDerivation ({
>  
>    };
>  
> -  meta = { inherit homepage license platforms; }
> +  meta = {
> +    broken = true; inherit homepage license platforms; }

thanks for noticing though!

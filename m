From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay: remove
Date: Fri, 13 May 2022 06:33:42 +0000
Message-ID: <172699.rc872044402@nixpkgs.nixlore.dev>
In-Reply-To: <172699.rc871544292@nixpkgs.nixlore.dev>
References: <172699@nixpkgs.nixlore.dev> <172699.rc871544292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172699#discussion_r872044402
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31082,8 +31082,6 @@ with pkgs;
>  
>    cryptop = python3.pkgs.callPackage ../applications/blockchains/cryptop { };
>  
> -  dashpay = callPackage ../applications/blockchains/dashpay { };

Oh, forgot to add that to the commit. Fixed.

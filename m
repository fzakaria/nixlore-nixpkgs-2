From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zesarux: init at 10.0
Date: Mon, 11 Oct 2021 19:49:28 +0000
Message-ID: <141281.rc726530576@nixpkgs.nixlore.dev>
In-Reply-To: <141281.patch.36f25f27ebef@nixpkgs.nixlore.dev>
References: <141281@nixpkgs.nixlore.dev> <141281.patch.36f25f27ebef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141281#discussion_r726530576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33139,6 +33139,10 @@ with pkgs;
>  
>    xcfun = callPackage ../development/libraries/science/chemistry/xcfun { };
>  
> +  zesarux = callPackage ../misc/emulators/zesarux {
> +    ssl = libressl;

Does this work with openssl here? if not just remove it.

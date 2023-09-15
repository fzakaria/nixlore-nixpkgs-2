From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replxx: init at 0.0.4
Date: Fri, 15 Sep 2023 12:11:52 +0000
Message-ID: <255275.rc1327202142@nixpkgs.nixlore.dev>
In-Reply-To: <255275.r1628812562@nixpkgs.nixlore.dev>
References: <255275@nixpkgs.nixlore.dev> <255275.r1628812562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255275#discussion_r1327202142
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34516,6 +34516,8 @@ with pkgs;
>  
>    rep-gtk = callPackage ../development/libraries/rep-gtk { };
>  
> +  replxx = callPackage ../development/libraries/replxx { };
> +

Placing packages in `pkgs/by-name` is the new recommended way for new packages: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

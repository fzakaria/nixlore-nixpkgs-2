From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 21:40:29 +0000
Message-ID: <144197.rc742356865@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc742346082@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc742346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r742356865
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32241,10 +32241,11 @@ with pkgs;
> [...]
>      nix
>      nixStable
> +    nix_2_3
>      nix_2_4
>      nixUnstable;
>  
> -  nixStatic = pkgsStatic.nix;
> +  nixStatic = pkgsStatic.nix_2_3;

I think I fixed it, let's see.

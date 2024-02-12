From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Mon, 12 Feb 2024 08:04:27 +0000
Message-ID: <184779.rc1485837860@nixpkgs.nixlore.dev>
In-Reply-To: <184779.r1874685528@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.r1874685528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r1485837860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3531,6 +3531,11 @@ with pkgs;
>  
>    dirb = callPackage ../tools/networking/dirb { };
>  
> +  dirbuster = callPackage ../tools/security/dirbuster {

What prevent you using RFC140 (pkg/by-name convention) ?

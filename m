From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Fri, 27 May 2022 00:41:18 +0000
Message-ID: <174578.rc883187106@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882012342@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882012342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r883187106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27754,7 +27754,7 @@ with pkgs;
>    };
>  
>    libreoffice = if stdenv.isDarwin
> -    then callPackage ../applications/office/libreoffice/darwin.nix {}
> +    then callPackage ../applications/office/libreoffice/darwin/darwin.nix {}

yeah, I implied that

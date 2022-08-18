From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickable: init at 7.4.0
Date: Thu, 18 Aug 2022 11:31:05 +0000
Message-ID: <178760.rc949017004@nixpkgs.nixlore.dev>
In-Reply-To: <178760.patch.16f3ccd54f06@nixpkgs.nixlore.dev>
References: <178760@nixpkgs.nixlore.dev> <178760.patch.16f3ccd54f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178760#discussion_r949017004
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12345,6 +12345,8 @@ with pkgs;
>  
>    clean = callPackage ../development/compilers/clean { };
>  
> +  clickable = python3Packages.callPackage ../development/tools/clickable {};

Please fix formatting issue here

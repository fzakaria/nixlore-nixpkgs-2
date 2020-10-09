From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zombietrackergps: init at 1.01
Date: Fri, 09 Oct 2020 19:46:47 +0000
Message-ID: <98689.rc502639406@nixpkgs.nixlore.dev>
In-Reply-To: <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
References: <98689@nixpkgs.nixlore.dev> <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98689#discussion_r502639406
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13211,6 +13211,8 @@ in
>  
>    ldb = callPackage ../development/libraries/ldb { };
>  
> +  ldutils = qt514.callPackage ../development/libraries/ldutils { };

According to the manual https://nixos.org/manual/nixpkgs/stable/#qt-library-all-packages-nix, this would go to `mkLibsForQt5`

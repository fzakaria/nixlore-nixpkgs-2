From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Thu, 15 Jun 2023 00:45:20 +0000
Message-ID: <237151.rc1230301693@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1230205359@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1230205359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1230301693
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -533,6 +533,9 @@ with pkgs;
>  
>    dinghy = with python3Packages; toPythonApplication dinghy;
>  
> +  djgpp = callPackage ../development/compilers/djgpp { };
> +  djgpp_i686 = lowPrio (djgpp.override { i686Build = true; });
> +

included

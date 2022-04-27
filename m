From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easycrypt: init at 2022.04
Date: Wed, 27 Apr 2022 20:04:16 +0000
Message-ID: <170602.rc860200112@nixpkgs.nixlore.dev>
In-Reply-To: <170602.rc859924227@nixpkgs.nixlore.dev>
References: <170602@nixpkgs.nixlore.dev> <170602.rc859924227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170602#discussion_r860200112
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3323,6 +3323,10 @@ with pkgs;
>  
>    earlyoom = callPackage ../os-specific/linux/earlyoom { };
>  
> +  easycrypt = callPackage ../applications/science/logic/easycrypt { };
> +
> +  easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };

What do you mean?

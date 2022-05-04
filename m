From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easycrypt: init at 2022.04
Date: Wed, 04 May 2022 05:12:25 +0000
Message-ID: <170602.rc864461646@nixpkgs.nixlore.dev>
In-Reply-To: <170602.rc859924227@nixpkgs.nixlore.dev>
References: <170602@nixpkgs.nixlore.dev> <170602.rc859924227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170602#discussion_r864461646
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

Would you like to elaborate or can I merge as is?

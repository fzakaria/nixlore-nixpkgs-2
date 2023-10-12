From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wmaker update
Date: Thu, 12 Oct 2023 00:46:29 +0000
Message-ID: <254316.rc1355919397@nixpkgs.nixlore.dev>
In-Reply-To: <254316.patch.9c255760abdb@nixpkgs.nixlore.dev>
References: <254316@nixpkgs.nixlore.dev> <254316.patch.9c255760abdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254316#discussion_r1355919397
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36670,8 +36670,7 @@ with pkgs;
>  
>    windowlab = callPackage ../applications/window-managers/windowlab { };
>  
> -  windowmaker = callPackage ../applications/window-managers/windowmaker { };
> -  dockapps = callPackage ../applications/window-managers/windowmaker/dockapps { };
> +  dockapps = callPackage ../by-name/wi/windowmaker/dockapps { };

Oh, this is something I didn't expect :sweat_smile: 

I guess it's not a problem, it will fall under a future refactoring of package sets

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wmaker update
Date: Thu, 12 Oct 2023 01:16:14 +0000
Message-ID: <254316.rc1355934074@nixpkgs.nixlore.dev>
In-Reply-To: <254316.rc1355919397@nixpkgs.nixlore.dev>
References: <254316@nixpkgs.nixlore.dev> <254316.rc1355919397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254316#discussion_r1355934074
X-GitHub-Login: AndersonTorres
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

Windowmaker dockapps live in a limbo.
In theory they can run in any window manager that provides dockapp support.
However, there are only Windowmaker and Afterstep that provides this.

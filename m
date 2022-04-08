From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dragon-drop: remove duplicate package
Date: Fri, 08 Apr 2022 09:16:24 +0000
Message-ID: <165932.rc845912986@nixpkgs.nixlore.dev>
In-Reply-To: <165932.rc835889398@nixpkgs.nixlore.dev>
References: <165932@nixpkgs.nixlore.dev> <165932.rc835889398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165932#discussion_r845912986
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2982,9 +2982,7 @@ with pkgs;
>  
>    dpic = callPackage ../tools/graphics/dpic { };
>  
> -  dragon-drop = callPackage ../tools/X11/dragon-drop {
> -    gtk = gtk3;
> -  };
> +  dragon-drop = throw "'dragon-drop' has been renamed to/replaced by 'xdragon'"; # Converted to throw 2022-03-27;

I also think throwing maybe a better option in this case.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] session-desktop-appimage: 1.8.6 -> 1.9.1
Date: Sun, 21 Aug 2022 21:37:00 +0000
Message-ID: <187336.rc950903284@nixpkgs.nixlore.dev>
In-Reply-To: <187336.patch.bc3d4bb2956e@nixpkgs.nixlore.dev>
References: <187336@nixpkgs.nixlore.dev> <187336.patch.bc3d4bb2956e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187336#discussion_r950903284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25602,7 +25602,7 @@ with pkgs;
>  
>    seshat = callPackage ../data/fonts/seshat { };
>  
> -  session-desktop-appimage = callPackage ../applications/networking/instant-messengers/session-desktop-appimage { };
> +  session-desktop = callPackage ../applications/networking/instant-messengers/session-desktop { };

I think we should add an alias to aliases.nix.

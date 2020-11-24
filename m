From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Tue, 24 Nov 2020 13:52:16 +0000
Message-ID: <102559.rc529560149@nixpkgs.nixlore.dev>
In-Reply-To: <102559.rc517157858@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.rc517157858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r529560149
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20428,8 +20429,12 @@ in
>    djview = libsForQt5.callPackage ../applications/graphics/djview { };
>    djview4 = pkgs.djview;
>  
> -  dmenu = callPackage ../applications/misc/dmenu { };
> -  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
> +  dmenu = callPackage ../applications/misc/dmenu {

This old default patch was removed by bumping to 5.0 in #98267. Now the same `patches` code can be used as for `slstatus` above.

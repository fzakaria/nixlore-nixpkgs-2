From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Wed, 04 Nov 2020 08:39:03 +0000
Message-ID: <102559.rc517175686@nixpkgs.nixlore.dev>
In-Reply-To: <102559.rc517157858@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.rc517157858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r517175686
X-GitHub-Login: ahdyt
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

Omg, how could there's a hacky thing.

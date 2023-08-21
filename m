From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waybar: remove waybar-hyprland
Date: Mon, 21 Aug 2023 15:53:50 +0000
Message-ID: <250551.rc1300314976@nixpkgs.nixlore.dev>
In-Reply-To: <250551.rc1300245154@nixpkgs.nixlore.dev>
References: <250551@nixpkgs.nixlore.dev> <250551.rc1300245154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250551#discussion_r1300314976
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32651,10 +32651,6 @@ with pkgs;
>  
>    waybar = callPackage ../applications/misc/waybar { };
>  
> -  waybar-hyprland = callPackage ../applications/misc/waybar {

Thanks, I was wondering how to do that.. I'll take a look at aliases real quick.

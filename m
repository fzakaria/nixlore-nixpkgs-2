From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waybar: remove waybar-hyprland
Date: Mon, 21 Aug 2023 15:06:57 +0000
Message-ID: <250551.rc1300245154@nixpkgs.nixlore.dev>
In-Reply-To: <250551.patch.6cf53137a199@nixpkgs.nixlore.dev>
References: <250551@nixpkgs.nixlore.dev> <250551.patch.6cf53137a199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250551#discussion_r1300245154
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32651,10 +32651,6 @@ with pkgs;
>  
>    waybar = callPackage ../applications/misc/waybar { };
>  
> -  waybar-hyprland = callPackage ../applications/misc/waybar {

A good practice in such scenarios is to include a line in `aliases.nix` with a throw message, so that people using this deceased expression know how to update their configs.

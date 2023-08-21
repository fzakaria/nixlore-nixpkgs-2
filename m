From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waybar: remove waybar-hyprland
Date: Mon, 21 Aug 2023 17:49:48 +0000
Message-ID: <250551.rc1300458731@nixpkgs.nixlore.dev>
In-Reply-To: <250551.patch.6cf53137a199@nixpkgs.nixlore.dev>
References: <250551@nixpkgs.nixlore.dev> <250551.patch.6cf53137a199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250551#discussion_r1300458731
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1823,6 +1823,7 @@ mapAliases ({
>    ### W ###
>  
>    wavesurfer = throw "wavesurfer has been removed: depended on snack which has been removed"; # Added 2022-04-21
> +  waybar-hyprland = throw "waybar-hyprland has been removed: hyprland support is built into waybar see https://github.com/Alexays/Waybar/wiki/Module:-Hyprland"; # Added 2023-08-21

```suggestion
  waybar-hyprland = throw "waybar-hyprland has been removed: hyprland support is now built into waybar by default."; # Added 2023-08-21
```

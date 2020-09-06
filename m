From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:21:24 +0000
Message-ID: <97256.rc484088646@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484088646
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,225 @@
> [...]
> +      services.gnome3.gnome-keyring.enable = true;
> +      services.gvfs.enable = true;
> +      services.udisks2.enable = true;
> +      services.upower.enable = mkDefault true; # config.powerManagement.enable;
> +      services.xserver.libinput.enable = mkDefault true;
> +      services.xserver.updateDbusEnvironment = true;
> +      services.geoclue2.enable = mkDefault true;
> +      # Use gnome-settings-daemon fork

```suggestion
```

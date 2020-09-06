From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:16:42 +0000
Message-ID: <97256.rc484081938@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484081938
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +      ];
> +
> +      programs.evince.enable = mkDefault true;
> +      programs.file-roller.enable = mkDefault true;
> +
> +      # Settings from elementary-default-settings
> +      environment.sessionVariables.GTK_CSD = "1";
> +      # environment.sessionVariables.GTK3_MODULES = [ "pantheon-filechooser-module" ];

```suggestion
```

From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Wed, 05 Apr 2023 00:08:11 +0000
Message-ID: <221730.rc1157881182@nixpkgs.nixlore.dev>
In-Reply-To: <221730.rc1157857831@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev> <221730.rc1157857831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#discussion_r1157881182
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/hyprland.nix b/nixos/modules/programs/hyprland.nix
> @@ -0,0 +1,87 @@
> [...]
> +    package = mkOption {
> +      type = types.path;
> +      default = defaultHyprlandPackage;
> +      defaultText = literalExpression ''
> +        pkgs.hyprland.override {
> +          enableXWayland = cfg.xwayland.enable;
> +          hidpiXWayland = cfg.xwayland.hidpi;
> +          nvidiaPatches = cfg.nvidiaPatches;

Yes, that's a good idea.

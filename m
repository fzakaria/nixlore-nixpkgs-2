From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Fri, 07 Apr 2023 12:38:31 +0000
Message-ID: <221730.rc1160673975@nixpkgs.nixlore.dev>
In-Reply-To: <221730.rc1157860002@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev> <221730.rc1157860002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#discussion_r1160673975
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/hyprland.nix b/nixos/modules/programs/hyprland.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      sessionVariables = {
> +        NIXOS_OZONE_WL = mkDefault "1";
> +      };

Either way, I do agree just leaving it off by default but possibly suggesting it (or providing an option for it?) is the more prudent move here

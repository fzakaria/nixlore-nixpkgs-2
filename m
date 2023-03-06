From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: allow change waybar package to use
Date: Mon, 06 Mar 2023 20:56:54 +0000
Message-ID: <218921.rc1127024802@nixpkgs.nixlore.dev>
In-Reply-To: <218921.patch.ffcf148a8dd6@nixpkgs.nixlore.dev>
References: <218921@nixpkgs.nixlore.dev> <218921.patch.ffcf148a8dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218921#discussion_r1127024802
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/waybar.nix b/nixos/modules/programs/waybar.nix
> @@ -5,16 +5,29 @@ with lib;
> [...]
> +        Which waybar package to use.
> +      '';
>      };
>    };
>  
> +  config =
> +    let
> +      cfg = config.programs.waybar;

Please move this let binding to the top of the the file.

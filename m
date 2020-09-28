From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 28 Sep 2020 08:31:14 +0000
Message-ID: <98299.rc495772854@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495496746@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495496746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495772854
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -318,6 +318,14 @@ let
>          '';
>        };
>  
> +      enableHomed = mkOption {
> +        default = config.systemd.homed.enable;
> +        type = types.bool;
> +        description = ''
> +          If enabled, pam_systemd_homed will attempt to unlock te homed user.

added you for this as Co-Author

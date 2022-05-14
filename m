From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sat, 14 May 2022 09:50:37 +0000
Message-ID: <168168.rc872959637@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc870562575@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc870562575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r872959637
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.strMatching "[0-7]{1,5}";
> +        default = "700";
> +        description = "The user's home directory mode in numeric format. See chmod(1).";

Agreed, I've updated the description.

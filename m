From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/deepin: init
Date: Sat, 29 Apr 2023 14:30:42 +0000
Message-ID: <227936.rc1181086092@nixpkgs.nixlore.dev>
In-Reply-To: <227936.rc1180880929@nixpkgs.nixlore.dev>
References: <227936@nixpkgs.nixlore.dev> <227936.rc1180880929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227936#discussion_r1181086092
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
> @@ -0,0 +1,208 @@
> [...]
> +        description = lib.mdDoc "List of packages for which gsettings are overridden.";
> +      };
> +    };
> +
> +    environment.deepin.excludePackages = mkOption {
> +      default = [ ];
> +      type = types.listOf types.package;
> +      description = lib.mdDoc "Which packages pantheon should exclude from the default environment";

a stupid mistake, fixed

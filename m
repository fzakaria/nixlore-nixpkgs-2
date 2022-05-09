From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Mon, 09 May 2022 15:46:22 +0000
Message-ID: <158793.rc868160978@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc861757713@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc861757713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r868160978
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,68 @@
> [...]
> +        description = ''
> +          What the filename should be for configuration files for keyd (Multiple are allowed in keyd)
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.services.keyd.enable {

fixed

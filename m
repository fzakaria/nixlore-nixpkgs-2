From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunar: init
Date: Sun, 26 Jun 2022 14:18:43 +0000
Message-ID: <179108.rc906825675@nixpkgs.nixlore.dev>
In-Reply-To: <179108.rc906802866@nixpkgs.nixlore.dev>
References: <179108@nixpkgs.nixlore.dev> <179108.rc906802866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179108#discussion_r906825675
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunar.nix b/nixos/modules/programs/thunar.nix
> @@ -0,0 +1,44 @@
> [...]
> +        example = literalExpression "with pkgs.xfce; [ thunar-archive-plugin thunar-volman ]";
> +      };
> +
> +    };
> +  };
> +
> +  config = mkIf cfg.enable (
> +    let package = pkgs.xfce.thunar.override { thunarPlugins = cfg.plugins; };

Done.

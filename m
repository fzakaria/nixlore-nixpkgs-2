From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 13:50:33 +0000
Message-ID: <179425.rc911052758@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc911035958@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc911035958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r911052758
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,51 @@
> [...]
> +      type = types.package;
> +      default = pkgs.phylactery;
> +      defaultText = literalExpression "pkgs.phylactery";
> +      description = "The Phylactery package to use";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

Thanks, applied!

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 08:48:40 +0000
Message-ID: <179387.rc908213550@nixpkgs.nixlore.dev>
In-Reply-To: <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908213550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foliate.nix b/nixos/modules/programs/foliate.nix
> @@ -0,0 +1,117 @@
> [...]
> +        type = types.str;
> +      };
> +    };
> +  };
> +  config = lib.mkIf config.programs.foliate.enable {
> +    environment.systemPackages = [ pkgs.foliate ];
> +
> +    programs.dconf.enable = true;

dconf is deprecated. Can't we use something else?

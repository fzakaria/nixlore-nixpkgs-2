From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 19:46:31 +0000
Message-ID: <179387.rc908879865@nixpkgs.nixlore.dev>
In-Reply-To: <179387.rc908213550@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.rc908213550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908879865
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

oh well...

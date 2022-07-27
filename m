From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ctop: init
Date: Wed, 27 Jul 2022 17:12:43 +0000
Message-ID: <183032.rc931310142@nixpkgs.nixlore.dev>
In-Reply-To: <183032.rc930476625@nixpkgs.nixlore.dev>
References: <183032@nixpkgs.nixlore.dev> <183032.rc930476625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183032#discussion_r931310142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ctop.nix b/nixos/modules/programs/ctop.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +  };

> maybe a home-manager module would be more useful then?

The program has like 5 options you can quickly configure in the TUI. Also a home-manager module would break saving those settings which is much more inconvenient.

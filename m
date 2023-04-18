From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Tue, 18 Apr 2023 20:28:36 +0000
Message-ID: <226771.rc1170535419@nixpkgs.nixlore.dev>
In-Reply-To: <226771.rc1170129072@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.rc1170129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1170535419
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "Bwc9876";
> +    repo = "ow-mod-man";
> +    rev = "cli_v${version}";
> +    sparseCheckout = [
> +      "owmods_cli"
> +      "owmods_core"
> +      "xtask"
> +    ];

Fixed the `sparseCheckout` issue. Removing it really allowed it to work with the old hash.

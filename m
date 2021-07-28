From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Wed, 28 Jul 2021 11:19:53 +0000
Message-ID: <131475.rc678208428@nixpkgs.nixlore.dev>
In-Reply-To: <131475.patch.005233baa29a@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.patch.005233baa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r678208428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +      coreutils
> +      curl
> +      git
> +      jq
> +      nix-prefetch-git
> +      nix-update
> +      nodePackages.node2nix
> +    ]}

This could be done with nix-shell.

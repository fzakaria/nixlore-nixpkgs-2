From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Mon, 17 Jul 2023 19:22:20 +0000
Message-ID: <242098.rc1265804735@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1256550693@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1256550693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1265804735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -21,13 +22,42 @@ in
> [...]
> +        default =
> +          if cfg.channel.enable
> +          then [
> +            "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
> +            "nixos-config=/etc/nixos/configuration.nix"
> +            "/nix/var/nix/profiles/per-user/root/channels"
> +          ]
> +          else [];

What's the difference?

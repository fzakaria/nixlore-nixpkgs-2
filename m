From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sun, 07 Feb 2021 14:04:14 +0000
Message-ID: <111951.rc571622091@nixpkgs.nixlore.dev>
In-Reply-To: <111951.rc571454686@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.rc571454686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r571622091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -0,0 +1,95 @@
> [...]
> +        '';
> +      };
> +
> +      extraConfig = mkOption {
> +        type = types.lines;
> +        default = "";
> +        description = ''
> +          Extra configuration options.

That would be great.

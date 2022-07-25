From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Mon, 25 Jul 2022 14:00:15 +0000
Message-ID: <182206.rc928919954@nixpkgs.nixlore.dev>
In-Reply-To: <182206.rc925670430@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.rc925670430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r928919954
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +        default = 9877;
> +        description = ''
> +          Query port for the server, will be added to allowedUDPPorts.
> +        '';
> +      };
> +
> +      hostSettings = mkOption {
> +        type = with types; attrsOf anything;

that wouldn't be easy at the type level, but warnings (or even assertions) are a good use for that.

From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Mon, 25 Jul 2022 13:50:38 +0000
Message-ID: <182206.rc928909002@nixpkgs.nixlore.dev>
In-Reply-To: <182206.rc925670430@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.rc925670430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r928909002
X-GitHub-Login: timhae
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

Yes, that is correct. Could I also prevent the module user from setting `password` in this way?

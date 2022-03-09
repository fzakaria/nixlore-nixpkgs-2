From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Wed, 09 Mar 2022 12:01:41 +0000
Message-ID: <163009.rc822576665@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc822040808@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc822040808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822576665
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +  serverConfig = configFormat.generate "nbd-server-config"
> +    ({
> +      generic = ({
> +        user = "root";
> +        group = "root";
> +        port = cfg.server.listenPort;
> +      }
> +      // cfg.server.extraOptions

Done.

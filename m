From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sun, 04 Jul 2021 20:59:01 +0000
Message-ID: <128189.rc663555957@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659204777@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659204777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r663555957
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +      server_name = mkDefault cfg.serverName;
> +      host = mkDefault cfg.host;
> +      port = mkDefault cfg.port;
> +      jetstream =
> +        optionalAttrs cfg.jetstream { store_dir = mkDefault cfg.dataDir; };
> +    };
> +
> +    systemd.services.nats = {

TIL! Thanks for mentioning :+1:

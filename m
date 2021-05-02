From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 02 May 2021 16:13:39 +0000
Message-ID: <109561.rc624718603@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc624654851@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc624654851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r624718603
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,162 @@
> [...]
> +    };
> +    tlsCert = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      example = "/var/lib/matrix-dendrite/server.cert";
> +      default = null;
> +      description = ''
> +        The path to the TLS certificate. Will use pre-existing cert
> +        if cfg.generateTls is not set true.

Done

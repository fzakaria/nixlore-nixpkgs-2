From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 02 May 2021 08:28:49 +0000
Message-ID: <109561.rc624654887@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r624654887
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,162 @@
> [...]
> +    };
> +    tlsKey = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      example = "/var/lib/matrix-dendrite/server.key";
> +      default = null;
> +      description = ''
> +        The path to the TLS key. Will use pre-existing key
> +        if cfg.generateTls is not set true.

Same here.

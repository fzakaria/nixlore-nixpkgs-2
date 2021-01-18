From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 18 Jan 2021 18:15:03 +0000
Message-ID: <109561.rc559734296@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559537418@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559537418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559734296
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,125 @@
> [...]
> +      default = "matrix-dendrite";
> +      description = ''
> +        The directory where matrix-dendrite stores its stateful data such as
> +        certificates, media and uploads.
> +      '';
> +    };
> +    httpPort = lib.mkOption {
> +      type = lib.types.int;

Done.

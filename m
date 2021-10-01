From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 03:07:06 +0000
Message-ID: <139174.rc719906283@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715953210@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715953210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r719906283
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +          description = ''the domain name of your instance (eg "lemmy.ml")'';
> +        };
> +        options.port = mkOption {
> +          type = types.port;
> +          default = 8536;
> +          description = "port where lemmy should listen for incoming requests";
> +        };
> +        # TODO: this is a secret, should not be in nix-store

adressed. Happy to take more feedback in case there is.

From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Fri, 19 Aug 2022 01:27:05 +0000
Message-ID: <155426.rc949721209@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949539388@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949539388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949721209
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
> @@ -0,0 +1,62 @@
> [...]
> +        and be used when switching to a new configuration.
> +        If set to `null`, a default configuration is used, where the only import is
> +        `<nixpkgs/nixos/modules/virtualisation/linode-image.nix>`
> +      '';
> +    };
> +
> +    virtualisation.linodeImage.compressionLevel = mkOption {
> +      type = types.int;

Added restriction in cbe62c62012

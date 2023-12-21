From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 19:51:04 +0000
Message-ID: <251687.rc1434444448@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1433822749@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1433822749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434444448
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +      description = mdDoc ''
> +        FIXME: Enables 'confinement' (explain what it does?)
> +        Enable the nixos systemd.services.cryptpad.confinement setting, including the necessary
> +        extra bind mounts.
> +      '';
> +    };
> +
> +    config = mkOption {

Fixed.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 17:46:05 +0000
Message-ID: <116074.rc605838034@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.642854055c43@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.642854055c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605838034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,1079 @@
> [...]
> +      enableACME = lib.mkOption {
> +        type = lib.types.bool;
> +        default = cfg.sslCertificate == null && cfg.sslCertificateKey == null;
> +        description = ''
> +          Whether an ACME certificate should be used to secure
> +          connections to the server.
> +        '';
> +      };

While it's in the defaults, ACME/non-ACME-behaviour should be visible just from exploring the NixOS options.

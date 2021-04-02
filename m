From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 02 Apr 2021 11:46:07 +0000
Message-ID: <116074.rc606201375@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc605838034@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc605838034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r606201375
X-GitHub-Login: talyz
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

Added a `defaultText` to clarify.

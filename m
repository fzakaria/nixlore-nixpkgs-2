From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 13:34:32 +0000
Message-ID: <231435.rc1193846846@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193803970@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193803970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193846846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,211 @@
> [...]
> +      };
> +
> +      withoutConnectionToken = mkOption {
> +        default = false;
> +        description = lib.mdDoc ''
> +          Run without a connection token. Only use this if the connection is secured by other means.
> +        '';
> +        example = "true";

Fixed.

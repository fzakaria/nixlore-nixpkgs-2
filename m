From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 13:34:28 +0000
Message-ID: <231435.rc1193846686@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193803600@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193803600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193846686
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,211 @@
> [...]
> +      };
> +
> +      extraArguments = mkOption {
> +        default = [ ];
> +        description = lib.mdDoc ''
> +          Additional arguments to pass to openvscode-server.
> +        '';
> +        example = ''[ "--log=info" ]'';

Fixed.

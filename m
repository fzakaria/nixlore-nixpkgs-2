From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 13:34:22 +0000
Message-ID: <231435.rc1193846554@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193803101@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193803101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193846554
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,211 @@
> [...]
> +      package = mkPackageOptionMD pkgs "openvscode-server" { };
> +
> +      extraPackages = mkOption {
> +        default = [ ];
> +        description = lib.mdDoc ''
> +          Additional packages to add to the openvscode-server {env}`PATH`.
> +        '';
> +        example = "[ pkgs.go ]";

Fixed.

From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Sun, 20 Jul 2025 19:21:14 +0000
Message-ID: <245511.rc2217927129@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.aa1397f99374@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.aa1397f99374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r2217927129
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/uboot-fwenv.nix b/nixos/modules/programs/uboot-fwenv.nix
> @@ -0,0 +1,64 @@
> [...]
> +      type = types.package;
> +      default = pkgs.ubootEnvTools;
> +      defaultText = literalExpression "pkgs.ubootEnvTools";
> +      description = ''
> +        Package providing U-Boot's environment tools (`fw_printenv` and
> +        `fw_setenv`) that is added to `environment.systemPackages`.
> +      '';
> +    };

Use `mkPackageOption` instead.

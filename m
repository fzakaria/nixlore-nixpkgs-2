From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 19:37:46 +0000
Message-ID: <217883.rc1148422351@nixpkgs.nixlore.dev>
In-Reply-To: <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1148422351
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -69,19 +69,48 @@ in
> [...]
> +      };
> +      mesaPackage32 = mkOption {
> +        type = types.package;
> +        default = pkgs.pkgsi686Linux.mesa_23;
> +        defaultText = literalExpression "pkgs.pkgsi686Linux.mesa_23";
> +        example = literalExpression "pkgs.pkgsi686Linux.mesa_22";
> +        description = lib.mdDoc ''
> +          Same as {option}`mesaPackage` but for the 32-bit mesa on 64-bit

One last lower case "mesa" here ^^"

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 19:21:49 +0000
Message-ID: <217883.rc1148420459@nixpkgs.nixlore.dev>
In-Reply-To: <217883.rc1148411721@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.rc1148411721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1148420459
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -69,21 +69,50 @@ in
> [...]
>  
> +      mesaPackage = mkOption {
> +        type = types.package;
> +        default = pkgs.mesa_23;
> +        defaultText = literalExpression "pkgs.mesa_23";
> +        example = literalExpression "pkgs.mesa_22";
> +        description = lib.mdDoc ''
> +          The mesa driver package used for rendering support on the system.

Honestly, I'd probably go for something like "to provide graphics drivers", even.

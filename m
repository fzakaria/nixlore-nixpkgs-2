From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 18:14:41 +0000
Message-ID: <217883.rc1148411799@nixpkgs.nixlore.dev>
In-Reply-To: <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1148411799
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -69,21 +69,50 @@ in
> [...]
> +        type = types.package;
> +        default = pkgs.mesa_23;
> +        defaultText = literalExpression "pkgs.mesa_23";
> +        example = literalExpression "pkgs.mesa_22";
> +        description = lib.mdDoc ''
> +          The mesa driver package used for rendering support on the system.
> +
> +          You should only need to adjust this if you require a newer mesa

Nit: not really the case? You can totally want to update for newer features and such.

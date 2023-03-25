From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 18:13:49 +0000
Message-ID: <217883.rc1148411695@nixpkgs.nixlore.dev>
In-Reply-To: <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1148411695
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -69,21 +69,50 @@ in
>        package = mkOption {
>          type = types.package;
>          internal = true;
> +        default = cfg.mesaPackage;
>          description = lib.mdDoc ''
>            The package that provides the OpenGL implementation.
> +
> +          The default is mesa's drivers which should cover all OpenGL-capable

Upstream spells Mesa with a capital M. We should too, probably.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Fri, 14 Oct 2022 02:16:20 +0000
Message-ID: <192667.rc995275259@nixpkgs.nixlore.dev>
In-Reply-To: <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r995275259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,44 @@
> [...]
> +  options.programs.direnv.enable = lib.mkOption {
> +    type = lib.types.bool;
> +    default = false;
> +    example = true;
> +    description = ''
> +      Whether to enable direnv integration. Takes care of both installation and
> +      setting up the sourcing of the shell. Additionally enables nix-direnv
> +      integration. Note that you need to logout and login for this change to apply.

This should mention the nix setting changes.

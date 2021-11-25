From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zen tweaks
Date: Thu, 25 Nov 2021 11:58:51 +0000
Message-ID: <147232.rc756827323@nixpkgs.nixlore.dev>
In-Reply-To: <147232.patch.04d312589cc8@nixpkgs.nixlore.dev>
References: <147232@nixpkgs.nixlore.dev> <147232.patch.04d312589cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147232#discussion_r756827323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cfs-zen-tweaks.nix b/nixos/modules/programs/cfs-zen-tweaks.nix
> @@ -0,0 +1,28 @@
> +# CFS Zen Tweaks
> +
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

Not using with lib; over the entire file is encouraged.

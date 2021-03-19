From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve zs-apc-spdu-ctl
Date: Fri, 19 Mar 2021 21:42:30 +0000
Message-ID: <116015.rc597989599@nixpkgs.nixlore.dev>
In-Reply-To: <116015@nixpkgs.nixlore.dev>
References: <116015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116015#discussion_r597989599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zs-apc-spdu-ctl.nix b/nixos/modules/programs/zs-apc-spdu-ctl.nix
> @@ -0,0 +1,71 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.programs.zs-apc-spdu-ctl;

this needs to be added to `nixos/modules/module-list.nix` for it to be used without an explicit import

From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sat, 31 Oct 2020 01:25:40 +0000
Message-ID: <100871.rc515439301@nixpkgs.nixlore.dev>
In-Reply-To: <100871.rc506999028@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.rc506999028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r515439301
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,123 @@
> +{ config, lib, pkgs, options, ... }:
> +with lib;
> +let
> +  cfg = config.services.ipfs-cluster;
> +  opt = options.services.ipfs-cluster;
> +
> +  # secret is by envvar, not flag
> +  initFlags = toString [

I figured there would be more flags soon enough

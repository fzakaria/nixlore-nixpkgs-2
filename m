From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/droidcam: init
Date: Wed, 13 Jan 2021 11:32:39 +0000
Message-ID: <109267.rc556454345@nixpkgs.nixlore.dev>
In-Reply-To: <109267.rc556452681@nixpkgs.nixlore.dev>
References: <109267@nixpkgs.nixlore.dev> <109267.rc556452681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109267#discussion_r556454345
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/droidcam.nix b/nixos/modules/programs/droidcam.nix
> @@ -0,0 +1,16 @@
> +{ lib, pkgs, config, ... }:
> +
> +with lib;
> +
> +{
> +  options.services.tox-node = {
> +    enable = mkEnableOption "DroidCam client";

`mkEnableOption` already provides a description: https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L92

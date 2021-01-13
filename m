From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/droidcam: init
Date: Wed, 13 Jan 2021 11:29:29 +0000
Message-ID: <109267.rc556452681@nixpkgs.nixlore.dev>
In-Reply-To: <109267.patch.a367ebf4e7a5@nixpkgs.nixlore.dev>
References: <109267@nixpkgs.nixlore.dev> <109267.patch.a367ebf4e7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109267#discussion_r556452681
X-GitHub-Login: SuperSandro2000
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

Please add a description.

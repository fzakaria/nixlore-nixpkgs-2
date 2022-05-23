From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/saleae-logic: init
Date: Mon, 23 May 2022 21:21:19 +0000
Message-ID: <174167.rc879875614@nixpkgs.nixlore.dev>
In-Reply-To: <174167.patch.91015fe19605@nixpkgs.nixlore.dev>
References: <174167@nixpkgs.nixlore.dev> <174167.patch.91015fe19605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174167#discussion_r879875614
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/saleae-logic.nix b/nixos/modules/hardware/saleae-logic.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.saleae-logic;
> +in
> +{
> +  options.hardware.saleae-logic = {
> +    enable = lib.mkOption {

mkEnableOption

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Sun, 09 Jan 2022 20:41:52 +0000
Message-ID: <146909.rc780829376@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r780829376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,307 @@
> +{ config, pkgs, lib, ... }:
> +
> +let
> +  inherit (lib) mkDefault mkEnableOption mkIf mkMerge mkOption types;
> +  inherit (lib) any attrValues flatten literalExpression nameValuePair;
> +  inherit (lib) mapAttrs' mapAttrsToList concatStrings concatMapStringsSep;

You don't think that using with lib or prefix all of these with lib is easer?

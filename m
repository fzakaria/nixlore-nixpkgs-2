From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Thu, 13 Jan 2022 18:26:37 +0000
Message-ID: <146909.rc784221340@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc780829376@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc780829376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r784221340
X-GitHub-Login: onny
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

`with lib;` is definitely better. Thanks for the hint!

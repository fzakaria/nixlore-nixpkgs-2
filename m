From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Wed, 12 Jan 2022 12:11:29 +0000
Message-ID: <146909.rc783017491@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc780829376@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc780829376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r783017491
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

Not sure, took it from Dokuwiki and Wordpress module https://github.com/NixOS/nixpkgs/blob/386234e2a61e1e8acf94dfa3a3d3ca19a6776efb/nixos/modules/services/web-apps/wordpress.nix#L4 , https://github.com/NixOS/nixpkgs/blob/386234e2a61e1e8acf94dfa3a3d3ca19a6776efb/nixos/modules/services/web-apps/dokuwiki.nix#L4
What would you prefer?

From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 14:39:04 +0000
Message-ID: <101071.rc584132754@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583126514@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583126514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584132754
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -0,0 +1,301 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  inherit (builtins) attrNames hasAttr isAttrs;
> +  inherit (lib) getLib;
> +  inherit (config.environment) etc;
> +  etcRule = arg:

Sure.

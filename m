From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Thu, 05 Jan 2023 20:48:56 +0000
Message-ID: <209192.rc1062883595@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1062830797@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1062830797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1062883595
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,189 @@
> +{ pkgs, config, lib, ... }: let
> +  cfg = config.services.cockpit;
> +  inherit (lib) types mkEnableOption mkOption mkIf mdDoc literalMD;
> +in {
> +  options = {
> +    services.cockpit = {
> +      enable = mkEnableOption (mdDoc "Cockpit");
> +      package = mkOption {

nice catch

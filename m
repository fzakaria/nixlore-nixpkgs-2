From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 20:16:25 +0000
Message-ID: <209192.rc1064042765@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064042765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> +{ pkgs, config, lib, ... }: let
> +  cfg = config.services.cockpit;
> +  inherit (lib) types mkEnableOption mkOption mkIf mdDoc literalMD mkPackageOptionMD;
> +  settingsFormat = pkgs.formats.ini {};
> +in {

```suggestion
{ pkgs, config, lib, ... }:

let
  cfg = config.services.cockpit;
  inherit (lib) types mkEnableOption mkOption mkIf mdDoc literalMD mkPackageOptionMD;
  settingsFormat = pkgs.formats.ini {};
in {
```

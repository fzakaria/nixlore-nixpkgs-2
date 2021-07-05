From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/looking-glass: init module
Date: Mon, 05 Jul 2021 23:59:35 +0000
Message-ID: <129386.rc664159951@nixpkgs.nixlore.dev>
In-Reply-To: <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
References: <129386@nixpkgs.nixlore.dev> <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129386#discussion_r664159951
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,60 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let
> +  settingsFormat = pkgs.formats.ini { };
> +  cfg = config.looking-glass;
> +in {
> +  options.looking-glass = {

```suggestion
  cfg = config.programs.looking-glass;
in {
  options.programs.looking-glass = {
```

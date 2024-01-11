From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Thu, 11 Jan 2024 07:19:10 +0000
Message-ID: <251015.rc1448390368@nixpkgs.nixlore.dev>
In-Reply-To: <251015.patch.56a43aaba8fa@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.patch.56a43aaba8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1448390368
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/quark-goldleaf.nix b/nixos/modules/programs/quark-goldleaf.nix
> @@ -0,0 +1,18 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.programs.quark-goldleaf;
> +in
> +{
> +  options = {
> +    programs.quark-goldleaf = {
> +      enable = lib.mkEnableOption (lib.mdDoc "quark-goldleaf with udev rules applied");

```suggestion
      enable = lib.mkEnableOption "quark-goldleaf with udev rules applied";
```

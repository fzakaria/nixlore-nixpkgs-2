From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 27 Jul 2020 00:13:59 +0000
Message-ID: <93777.rc460591879@nixpkgs.nixlore.dev>
In-Reply-To: <93777.rc460572186@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.rc460572186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460591879
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> +{ lib, pkgs, config, ... }:
> +let
> +  cfg = config.services.matrix-corporal;
> +in
> +{
> +  options.services.matrix-corporal = {
> +    enable = lib.mkEnableOption "Enable matrix-corporal";
> +

In general I really like it when modules provide this option. Makes it easy to "roll your  own" fork, or use a package from a different nix channel without having  to resort to using overlays/overriding the package set.

Im  not sure what the general rule is for having it is

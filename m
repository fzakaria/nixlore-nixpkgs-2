From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Sun, 23 Jul 2023 20:39:40 +0000
Message-ID: <240989.rc1271555333@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1271115623@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1271115623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271555333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -1,26 +1,29 @@
> [...]
> -in {
> +in
> +{
>    options.programs.river = {
>      enable = mkEnableOption (lib.mdDoc "river, a dynamic tiling Wayland compositor");
>  
>      package = mkOption {
>        type = with types; nullOr package;

That is a bit weird and feels hacky. Can we avoid this?

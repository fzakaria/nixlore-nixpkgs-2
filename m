From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Sat, 11 Sep 2021 00:34:49 +0000
Message-ID: <120087.rc706530870@nixpkgs.nixlore.dev>
In-Reply-To: <120087.patch.ec2690c67f4f@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev> <120087.patch.ec2690c67f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#discussion_r706530870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -1,9 +1,17 @@
>  { config, lib, pkgs, ... }:
>  
>  with lib;
> +
> +let
> +  cfg = config.xdg.mime;
> +  opts = with types; attrsOf (

Please choose a better name than `opts`.

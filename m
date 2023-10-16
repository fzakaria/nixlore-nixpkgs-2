From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 09:15:00 +0000
Message-ID: <244941.rc1360365880@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359832160@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359832160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360365880
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,998 +1,197 @@
>  { config, lib, pkgs, ... }:
>  
>  let
> -  inherit (lib) literalExpression mdDoc mkEnableOption mkIf mkOption mkPackageOptionMD mkRenamedOptionModule types versionAtLeast;
> +  inherit (lib) mkOption types mdDoc literalExpression;

I've been asked the opposite the past few months. I'll do some research to see if I can figure out which one it is.

Also, see Sandros comment about the inherit list. I believe the listed ones are used often enough to warrant them being there.

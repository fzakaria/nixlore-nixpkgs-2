From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Wed, 26 Apr 2023 21:50:34 +0000
Message-ID: <227765.rc1178432097@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1178432097
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
> @@ -0,0 +1,27 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +{
> +  options = {
> +    programs.darling = {
> +      enable = mkOption {

`mkEnableOption` does work here?

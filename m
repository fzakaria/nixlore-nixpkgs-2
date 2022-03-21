From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Mon, 21 Mar 2022 10:16:08 +0000
Message-ID: <164260.rc830939597@nixpkgs.nixlore.dev>
In-Reply-To: <164260.rc827779327@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.rc827779327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r830939597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -0,0 +1,11 @@
> +{ pkgs, lib, config, ... }:
> +{
> +  options = {
> +    programs.nix-ld.enable = lib.mkEnableOption "nix-ld";

Linked to upstream documentation. This one also has nix examples.

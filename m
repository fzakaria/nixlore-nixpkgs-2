From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Tue, 28 Mar 2023 21:11:51 +0000
Message-ID: <223447.rc1151156705@nixpkgs.nixlore.dev>
In-Reply-To: <223447.rc1151119328@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.rc1151119328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1151156705
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -0,0 +1,32 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.programs.minipro;
> +in

I just put `lib.` in front of everything myself, but it's probably fine as-is (tbh the inherits clutter more than they help usually)

I don't believe we have any hard rules on it yet, so I'd say probably leave it unless someone else says otherwise

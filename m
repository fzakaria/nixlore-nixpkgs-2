From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 24 Aug 2023 13:18:37 +0000
Message-ID: <251162.rc1304309637@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1304309637
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
> @@ -0,0 +1,48 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

I think there is an ongoing effort to remove file-wide `with lib;` statements. Please use `inherit (lib) ...` or prefix with `lib.` (or a hybrid combination) instead.

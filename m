From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Fri, 03 Feb 2023 11:50:08 +0000
Message-ID: <212199.rc1095716539@nixpkgs.nixlore.dev>
In-Reply-To: <212199.rc1095376432@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev> <212199.rc1095376432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#discussion_r1095716539
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/miriway.nix b/nixos/modules/programs/miriway.nix
> @@ -0,0 +1,62 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

I do agree with you, but I think this might need a treewide fix. That part was copied verbatim from Sway's module for consistency, and most modules I checked unfortunately use a global `with lib`.

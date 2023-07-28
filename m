From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Fri, 28 Jul 2023 14:42:03 +0000
Message-ID: <245412.rc1277639864@nixpkgs.nixlore.dev>
In-Reply-To: <245412.patch.010374320d4c@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev> <245412.patch.010374320d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#discussion_r1277639864
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/busylight.nix b/nixos/modules/hardware/busylight.nix
> @@ -0,0 +1,25 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

This needs to be removed. Add the`lib.` prefix instead.

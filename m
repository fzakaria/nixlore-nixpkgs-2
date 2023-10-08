From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 19:01:02 +0000
Message-ID: <259784.rc1349761827@nixpkgs.nixlore.dev>
In-Reply-To: <259784.patch.d147d7feed63@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.patch.d147d7feed63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349761827
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-autorandr.nix b/nixos/modules/services/misc/spice-autorandr.nix
> @@ -0,0 +1,27 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

We try to reduce the amount of `with lib;` so new modules should not introduce this.

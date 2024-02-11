From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sun, 11 Feb 2024 05:01:49 +0000
Message-ID: <181145.rc1485463703@nixpkgs.nixlore.dev>
In-Reply-To: <181145.rc1405186866@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.rc1405186866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1485463703
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/realmd.nix b/nixos/modules/services/admin/realmd.nix
> @@ -0,0 +1,49 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let

why was this marked resolved? the suggestion was not included and there's no reasoning against it.

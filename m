From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 23 Oct 2023 23:00:16 +0000
Message-ID: <245005.rc1369355425@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1369355425
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,73 @@
> +{ config
> +, lib
> +, pkgs
> +, ...
> +}:
> +let
> +  inherit (lib.modules) mkIf;
> +  inherit (lib.options) mkDefault mkEnableOption mkPackageOption;

this no longer works due to the removal of mkDefault: https://github.com/NixOS/nixpkgs/commit/fb4fc93a3eacab755184924ae7bbb3d1e28e5575

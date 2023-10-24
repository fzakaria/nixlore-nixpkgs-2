From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Tue, 24 Oct 2023 04:23:23 +0000
Message-ID: <245005.rc1369616322@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1369355425@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1369355425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1369616322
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

indeed, it seems like i've just pulled out a random commit with a seemingly-relevant message. my bad!

still, this did not work for me due to `lib.options.mkDefault` not existing. it should be updated to the current whereabouts of this function.

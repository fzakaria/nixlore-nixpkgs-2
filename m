From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanservjs: init at 2.27.1; nixos/scanservjs: init
Date: Fri, 20 Sep 2024 01:31:23 +0000
Message-ID: <249806.rc1767801904@nixpkgs.nixlore.dev>
In-Reply-To: <249806.rc1765373678@nixpkgs.nixlore.dev>
References: <249806@nixpkgs.nixlore.dev> <249806.rc1765373678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249806#discussion_r1767801904
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -0,0 +1,140 @@
> [...]
> +, lib
> +, pkgs
> +, ... }:
> +
> +let
> +  cfg = config.services.scanservjs;
> +  settings = {
> +    scanimage = "${pkgs.sane-backends}/bin/scanimage";

done!

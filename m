From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Mon, 07 Aug 2023 22:43:34 +0000
Message-ID: <247037.rc1286438418@nixpkgs.nixlore.dev>
In-Reply-To: <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1286438418
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,66 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.tang;
> +in
> +{

add yourself to the meta.maintainers?

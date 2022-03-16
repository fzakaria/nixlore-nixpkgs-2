From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Wed, 16 Mar 2022 20:17:27 +0000
Message-ID: <164260.rc828409810@nixpkgs.nixlore.dev>
In-Reply-To: <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r828409810
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -0,0 +1,11 @@
> +{ pkgs, lib, config, ... }:
> +{

I think there is a maintainers attribute you can use here as well

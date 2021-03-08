From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calamares: fix python modules
Date: Mon, 08 Mar 2021 08:03:07 +0000
Message-ID: <115344.rc589231546@nixpkgs.nixlore.dev>
In-Reply-To: <115344.patch.bb0bc3c1f8bd@nixpkgs.nixlore.dev>
References: <115344@nixpkgs.nixlore.dev> <115344.patch.bb0bc3c1f8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115344#discussion_r589231546
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/partition-manager.nix b/nixos/modules/programs/partition-manager.nix
> @@ -0,0 +1,19 @@
> +{ config, lib, pkgs, ... }:

What value does this service add over just adding the package to your closure?

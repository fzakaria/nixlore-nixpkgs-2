From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oddjob: init at 0.34.7
Date: Sun, 31 Jul 2022 20:30:39 +0000
Message-ID: <181366.rc934035685@nixpkgs.nixlore.dev>
In-Reply-To: <181366.patch.1290ef8ea4bc@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev> <181366.patch.1290ef8ea4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366#discussion_r934035685
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
> @@ -0,0 +1,36 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let
> +  pkg = pkgs.oddjob;

A configurable `package` option would be nice.

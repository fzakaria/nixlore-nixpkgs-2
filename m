From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 3.1.0
Date: Mon, 23 Nov 2020 20:02:59 +0000
Message-ID: <102552.rc528963600@nixpkgs.nixlore.dev>
In-Reply-To: <102552.rc528206040@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev> <102552.rc528206040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528963600
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flood/default.nix b/pkgs/applications/networking/flood/default.nix
> @@ -0,0 +1,17 @@
> +{ pkgs, nodejs, nodePackages, stdenv, lib, ... }:
> +
> +let
> +  nodePackagesLocal = import ./node-composition.nix {

For context: All the node package definitions actually increase the repository size over time since they get regenerated a lot and each version is kept in git history.

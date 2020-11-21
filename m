From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 3.1.0
Date: Sat, 21 Nov 2020 15:06:30 +0000
Message-ID: <102552.rc528206040@nixpkgs.nixlore.dev>
In-Reply-To: <102552.patch.4440ec391994@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev> <102552.patch.4440ec391994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528206040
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

Can this reuse the shared node packages in nixpkgs? 9000 lines for one package is a bit much.

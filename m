From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Sun, 11 Feb 2024 04:59:54 +0000
Message-ID: <219942.rc1485463525@nixpkgs.nixlore.dev>
In-Reply-To: <219942.r1874303123@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.r1874303123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1485463525
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/druid/default.nix b/pkgs/applications/networking/cluster/druid/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, extensions ? { }
> +, libJars ? [ ]
> +}:
> +with lib;

again, uses of `with` like this would be nice to have removed.

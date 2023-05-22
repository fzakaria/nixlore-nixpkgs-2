From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootimages: init at 4.0.3-12704
Date: Mon, 22 May 2023 10:48:26 +0000
Message-ID: <233387.rc1200339724@nixpkgs.nixlore.dev>
In-Reply-To: <233387.patch.98c518221d0a@nixpkgs.nixlore.dev>
References: <233387@nixpkgs.nixlore.dev> <233387.patch.98c518221d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233387#discussion_r1200339724
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mlxbf-bootimages/default.nix b/pkgs/misc/mlxbf-bootimages/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, lib
> +, fetchurl
> +, dpkg
> +}:
> +
> +let
> +  mainVersion = "4.0.2";

I would rather put mainVersion in the version and compute mainVersion from version so you can override properly.

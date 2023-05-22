From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootimages: init at 4.0.3-12704
Date: Mon, 22 May 2023 11:37:58 +0000
Message-ID: <233387.rc1200393494@nixpkgs.nixlore.dev>
In-Reply-To: <233387.rc1200339724@nixpkgs.nixlore.dev>
References: <233387@nixpkgs.nixlore.dev> <233387.rc1200339724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233387#discussion_r1200393494
X-GitHub-Login: nikstur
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

Good point.

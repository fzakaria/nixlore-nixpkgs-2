From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gazelle-origin: init at 3.0.0
Date: Thu, 08 Dec 2022 08:35:26 +0000
Message-ID: <203542.rc1043065421@nixpkgs.nixlore.dev>
In-Reply-To: <203542.patch.3e0afdc59681@nixpkgs.nixlore.dev>
References: <203542@nixpkgs.nixlore.dev> <203542.patch.3e0afdc59681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203542#discussion_r1043065421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bencoder/default.nix b/pkgs/development/python-modules/bencoder/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, python3Packages
> +, fetchPypi
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "bencoder";
> +  version = "0.2.0";
> +

format is missing. If the packaging format is setuptools then we can likely drop it below.

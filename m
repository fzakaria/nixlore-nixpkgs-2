From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: fix execution of Python test suite
Date: Mon, 05 Jun 2023 09:59:49 +0000
Message-ID: <234961.rc1217834231@nixpkgs.nixlore.dev>
In-Reply-To: <234961.rc1216480849@nixpkgs.nixlore.dev>
References: <234961@nixpkgs.nixlore.dev> <234961.rc1216480849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234961#discussion_r1217834231
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -89,13 +94,6 @@ buildPythonPackage rec {
>  
>    doInstallCheck = true;

Also, explicitly set `doCheck = true;`

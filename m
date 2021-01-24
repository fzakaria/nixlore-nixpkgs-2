From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sun, 24 Jan 2021 21:29:58 +0000
Message-ID: <110553.rc563358681@nixpkgs.nixlore.dev>
In-Reply-To: <110553.rc563146586@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev> <110553.rc563146586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#discussion_r563358681
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, docutils }:
> +
> +buildPythonPackage rec {
> +  pname = "rstcheck";
> +  version = "3.3.1";
> +

Thanks, i didnt know this.

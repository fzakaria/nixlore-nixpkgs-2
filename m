From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ratelim: init at 0.1.6
Date: Sat, 10 Jul 2021 15:27:34 +0000
Message-ID: <129843.rc667352381@nixpkgs.nixlore.dev>
In-Reply-To: <129843.rc667336430@nixpkgs.nixlore.dev>
References: <129843@nixpkgs.nixlore.dev> <129843.rc667336430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129843#discussion_r667352381
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratelim/default.nix b/pkgs/development/python-modules/ratelim/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, decorator
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ratelim";
> +  version = "0.1.1";

It is a dependency for [Geocoder](https://geocoder.readthedocs.io) – library I would like to use.
I modified package code to get version 0.1.6 from PyPI.

From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykickstart: init at 3.34
Date: Fri, 29 Apr 2022 10:40:23 +0000
Message-ID: <170064.rc861688955@nixpkgs.nixlore.dev>
In-Reply-To: <170064.patch.c5f462139535@nixpkgs.nixlore.dev>
References: <170064@nixpkgs.nixlore.dev> <170064.patch.c5f462139535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170064#discussion_r861688955
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykickstart/default.nix b/pkgs/development/python-modules/pykickstart/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, python

python isn't used here

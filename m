From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sanic: 21.3.4 -> 21.9.1, sanic-routing: 0.6.2 -> 0.7.2
Date: Thu, 04 Nov 2021 23:55:22 +0000
Message-ID: <144672.rc743303951@nixpkgs.nixlore.dev>
In-Reply-To: <144672.patch.88cee8a3d84c@nixpkgs.nixlore.dev>
References: <144672@nixpkgs.nixlore.dev> <144672.patch.88cee8a3d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144672#discussion_r743303951
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-sanic/default.nix b/pkgs/development/python-modules/pytest-sanic/default.nix
> @@ -47,5 +47,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/yunstanford/pytest-sanic/";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ costrouc ];
> +    broken = true; # 2021-11-04

This package is not dependency of any other package now that `sanic` itself doesn't depend on it.

It is a good candidate for removal.

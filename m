From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docker: 4.4.3 -> 4.4.4
Date: Tue, 09 Mar 2021 00:43:46 +0000
Message-ID: <115454.rc589855167@nixpkgs.nixlore.dev>
In-Reply-To: <115454.patch.416afb5196ea@nixpkgs.nixlore.dev>
References: <115454@nixpkgs.nixlore.dev> <115454.patch.416afb5196ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115454#discussion_r589855167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
> @@ -1,4 +1,8 @@
> [...]
> +{ lib
> +, stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, isPy27
>  , backports_ssl_match_hostname
>  , mock
>  , paramiko

Please remove pytest from inputs.

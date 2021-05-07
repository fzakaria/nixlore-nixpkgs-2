From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Fri, 07 May 2021 10:36:52 +0000
Message-ID: <121643.rc628105976@nixpkgs.nixlore.dev>
In-Reply-To: <121643.patch.c9afcce265b5@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.patch.c9afcce265b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628105976
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildPythonPackage, fetchPypi, cmake, gcc10, perl }:
> +
> +buildPythonPackage rec {
> +  version = "0.11.13";
> +  pname = "awscrt";
> +
> +  propagateBuildInputs = [ cmake gcc10 perl ];

Looks like a typo, but I don't think packages that use `awscrt` need these build tools.

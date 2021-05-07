From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Fri, 07 May 2021 18:07:19 +0000
Message-ID: <120909.rc628411597@nixpkgs.nixlore.dev>
In-Reply-To: <120909.rc621504652@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.rc621504652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r628411597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, cython }:
> +
> +buildPythonPackage rec {
> +  pname = "cwcwidth";
> +  version = "0.1.4";

pyproject is likely to be the more supported use case moving forward

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Durus
Date: Wed, 27 Apr 2022 14:23:39 +0000
Message-ID: <170627.rc859866094@nixpkgs.nixlore.dev>
In-Reply-To: <170627.patch.89930b6786df@nixpkgs.nixlore.dev>
References: <170627@nixpkgs.nixlore.dev> <170627.patch.89930b6786df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170627#discussion_r859866094
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "durus";
> +  version = "4.2";
> +
> +  src = fetchFromGitHub {

In general, I'd prefer to fetch the release tarballs from Pypi via `fetchPypi` unless there's a reason against it.

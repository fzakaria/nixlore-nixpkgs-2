From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykka: 2.0.1 -> 2.0.3
Date: Sat, 26 Dec 2020 22:55:24 +0000
Message-ID: <107629.rc549039816@nixpkgs.nixlore.dev>
In-Reply-To: <107629.patch.22a277f655d9@nixpkgs.nixlore.dev>
References: <107629@nixpkgs.nixlore.dev> <107629.patch.22a277f655d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107629#discussion_r549039816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykka/default.nix b/pkgs/development/python-modules/pykka/default.nix
> @@ -1,27 +1,20 @@
> [...]
> -, fetchFromGitHub
> -}:
> +{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, pytest-mock }:
>  
>  buildPythonPackage rec {
> -  pname = "pykka";
> -  version = "2.0.1";
> +  pname = "Pykka";

Does this require a rename in all-packages?

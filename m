From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykka: 2.0.1 -> 2.0.3
Date: Sun, 27 Dec 2020 00:17:36 +0000
Message-ID: <107629.rc549045764@nixpkgs.nixlore.dev>
In-Reply-To: <107629.rc549039816@nixpkgs.nixlore.dev>
References: <107629@nixpkgs.nixlore.dev> <107629.rc549039816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107629#discussion_r549045764
X-GitHub-Login: marsam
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

I don't think it's needed, since this change _just_ updates the derivation name

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykka: 2.0.1 -> 2.0.3
Date: Mon, 28 Dec 2020 01:13:41 +0000
Message-ID: <107629.rc549185155@nixpkgs.nixlore.dev>
In-Reply-To: <107629.rc549039816@nixpkgs.nixlore.dev>
References: <107629@nixpkgs.nixlore.dev> <107629.rc549039816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107629#discussion_r549185155
X-GitHub-Login: jonringer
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

it's not needed. Attrs shoudl now follow PEP 0503

According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)

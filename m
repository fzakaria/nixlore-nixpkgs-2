From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.capstone: aarch64 platform name
Date: Sat, 23 Jan 2021 12:19:29 +0000
Message-ID: <110548.rc563146205@nixpkgs.nixlore.dev>
In-Reply-To: <110548.patch.b84835ebde69@nixpkgs.nixlore.dev>
References: <110548@nixpkgs.nixlore.dev> <110548.patch.b84835ebde69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110548#discussion_r563146205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -1,21 +1,24 @@
> [...]
> +{ buildPythonPackage
> +, capstone
>  , fetchpatch
> +, fetchPypi
> +, lib
>  , setuptools
> -, capstone
> +, stdenv

stdenv and lib should be the first in that order.

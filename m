From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 14:56:47 +0000
Message-ID: <211901.rc1083298671@nixpkgs.nixlore.dev>
In-Reply-To: <211901.patch.7997466ccda8@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.patch.7997466ccda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1083298671
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, argcomplete
> +, buildPythonPackage
> +, colorlog
> +, fetchFromGitHub
> +, fetchpatch
> +, flit-core

non-blocking nit: flit-core isn't used here

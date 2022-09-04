From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 0.24.4 -> 1.0.5
Date: Sun, 04 Sep 2022 21:54:52 +0000
Message-ID: <187008.rc962374132@nixpkgs.nixlore.dev>
In-Reply-To: <187008.rc950768269@nixpkgs.nixlore.dev>
References: <187008@nixpkgs.nixlore.dev> <187008.rc950768269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187008#discussion_r962374132
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,38 +1,38 @@
>  { buildPythonPackage, fetchFromGitHub, fetchpatch, lib, pythonOlder
> -, clang_7, python2
> +, clang_12, python, python2, sd

Most likely not, but it is only a build dep.

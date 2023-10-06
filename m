From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.xdot: 1.2 -> 1.3
Date: Fri, 06 Oct 2023 11:37:38 +0000
Message-ID: <255254.rc1348607974@nixpkgs.nixlore.dev>
In-Reply-To: <255254.patch.2f244e3647bd@nixpkgs.nixlore.dev>
References: <255254@nixpkgs.nixlore.dev> <255254.patch.2f244e3647bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255254#discussion_r1348607974
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -1,31 +1,58 @@
> -{ lib, buildPythonPackage, fetchPypi, isPy3k, python, xvfb-run
> -, wrapGAppsHook, gobject-introspection, pygobject3, graphviz, gtk3, numpy }:
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, isPy3k

`isPy3k` is unused.

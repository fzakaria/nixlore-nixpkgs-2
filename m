From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest_xdist: fix build
Date: Fri, 04 Dec 2020 15:03:05 +0000
Message-ID: <105878.rc536162431@nixpkgs.nixlore.dev>
In-Reply-To: <105878.rc536106871@nixpkgs.nixlore.dev>
References: <105878@nixpkgs.nixlore.dev> <105878.rc536106871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105878#discussion_r536162431
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -1,30 +1,27 @@
> -{ stdenv, fetchPypi, buildPythonPackage, execnet, pytest
> +{ stdenv, fetchPypi, buildPythonPackage, execnet, pytest_6

I did this one, pytest_xdist_2 only works with pytest_6. This was back like 2 months ago

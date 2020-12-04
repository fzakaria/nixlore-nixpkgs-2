From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest_xdist: fix build
Date: Fri, 04 Dec 2020 13:41:02 +0000
Message-ID: <105878.rc536106871@nixpkgs.nixlore.dev>
In-Reply-To: <105878.patch.46714a37b86f@nixpkgs.nixlore.dev>
References: <105878@nixpkgs.nixlore.dev> <105878.patch.46714a37b86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105878#discussion_r536106871
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -1,30 +1,27 @@
> -{ stdenv, fetchPypi, buildPythonPackage, execnet, pytest
> +{ stdenv, fetchPypi, buildPythonPackage, execnet, pytest_6

but you did make the changes in this file, right?

pytest == pytest 6 so don't change this

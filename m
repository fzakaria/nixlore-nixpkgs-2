From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Wed, 17 Nov 2021 16:39:38 +0000
Message-ID: <141040.rc751424624@nixpkgs.nixlore.dev>
In-Reply-To: <141040.rc725843731@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.rc725843731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r751424624
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -1,13 +1,14 @@
> -{ lib, stdenv, fetchFromGitLab, fetchpatch, cmake, perl, python3, boost, valgrind

Yes, valgrind does not seem to be required anymore. There is no valgrind mandatory requirement by SimGrid's build system nor runtime code, and SimGrid main devs told me that it should not be required now.

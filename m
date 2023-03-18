From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy3Packages.greenlet: Set null for pypi; pypy3Packages.six: Disable failing test
Date: Sat, 18 Mar 2023 14:09:12 +0000
Message-ID: <221792.rc1141024906@nixpkgs.nixlore.dev>
In-Reply-To: <221792.patch.63a3c7c63669@nixpkgs.nixlore.dev>
References: <221792@nixpkgs.nixlore.dev> <221792.patch.63a3c7c63669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221792#discussion_r1141024906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
> @@ -12,7 +12,6 @@ buildPythonPackage rec {
>    pname = "greenlet";
>    version = "2.0.2";
>    format = "setuptools";
> -  disabled = isPyPy; # builtin for pypy

I think this would have been worth keeping.

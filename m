From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-application: init at 3.0.3
Date: Mon, 20 Sep 2021 22:56:27 +0000
Message-ID: <138587.rc712569183@nixpkgs.nixlore.dev>
In-Reply-To: <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
References: <138587@nixpkgs.nixlore.dev> <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138587#discussion_r712569183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, isPy3k, buildPythonPackage, fetchFromGitHub, fetchpatch, zope_interface, twisted }:
> +
> +buildPythonPackage rec {
> +  pname = "python3-application";
> +  version = "3.0.3";
> +
> +  disabled = !isPy3k;

This should use pythonOlder instead.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python3-eventlib: init at 0.3.0
Date: Mon, 20 Sep 2021 23:01:28 +0000
Message-ID: <138591.rc712571220@nixpkgs.nixlore.dev>
In-Reply-To: <138591.patch.871ab2fff23e@nixpkgs.nixlore.dev>
References: <138591@nixpkgs.nixlore.dev> <138591.patch.871ab2fff23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138591#discussion_r712571220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, zope_interface, twisted, greenlet }:
> +
> +buildPythonPackage rec {
> +  pname = "python3-eventlib";
> +  version = "0.3.0";
> +
> +  disabled = !isPy3k;

This should use pythonOlder instead.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-msrplib: init at 0.21.1
Date: Tue, 28 Sep 2021 20:45:09 +0000
Message-ID: <139557.rc717950149@nixpkgs.nixlore.dev>
In-Reply-To: <139557.patch.aef087008936@nixpkgs.nixlore.dev>
References: <139557@nixpkgs.nixlore.dev> <139557.patch.aef087008936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139557#discussion_r717950149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, python3-application
> +, python3-gnutls, python3-eventlib, twisted, zope_interface }:
> +
> +buildPythonPackage rec {
> +  pname = "python3-msrplib";
> +  version = "0.21.1";
> +
> +  disabled = !isPy3k;

Please use pythonOlder instead.

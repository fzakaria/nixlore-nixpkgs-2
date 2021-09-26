From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-application: init at 3.0.3
Date: Sun, 26 Sep 2021 20:02:11 +0000
Message-ID: <138587.rc716253709@nixpkgs.nixlore.dev>
In-Reply-To: <138587.rc712569183@nixpkgs.nixlore.dev>
References: <138587@nixpkgs.nixlore.dev> <138587.rc712569183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138587#discussion_r716253709
X-GitHub-Login: charlieshanley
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

I think it is appropriate to use `isPy3k` for this package, because python3 is in the name.

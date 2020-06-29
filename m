From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{confuse,mediafile}: init
Date: Mon, 29 Jun 2020 21:19:41 +0000
Message-ID: <91789.rc447260408@nixpkgs.nixlore.dev>
In-Reply-To: <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
References: <91789@nixpkgs.nixlore.dev> <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91789#discussion_r447260408
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
> @@ -0,0 +1,29 @@
> +{ buildPythonPackage
> +, enum34
> +, fetchPypi
> +, lib
> +, pythonOlder
> +, pythonPackages

don't import pythonPackages while in `python-modules, just import the individual packages
```suggestion
```

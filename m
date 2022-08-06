From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.typish: init at 1.9.3
Date: Sat, 06 Aug 2022 03:09:02 +0000
Message-ID: <167795.rc939472923@nixpkgs.nixlore.dev>
In-Reply-To: <167795.patch.d51e8de8c6c3@nixpkgs.nixlore.dev>
References: <167795@nixpkgs.nixlore.dev> <167795.patch.d51e8de8c6c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167795#discussion_r939472923
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typish/default.nix b/pkgs/development/python-modules/typish/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "typish";
> +  version = "1.9.3";
> +  format = "wheel";

wheels are discouraged as they likely lack tests, if possible, please try to package this using source and ensure that tests are being ran

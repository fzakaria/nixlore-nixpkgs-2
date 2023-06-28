From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygsl: init at 2.3.3
Date: Wed, 28 Jun 2023 17:53:13 +0000
Message-ID: <238058.rc1245572058@nixpkgs.nixlore.dev>
In-Reply-To: <238058.rc1243484634@nixpkgs.nixlore.dev>
References: <238058@nixpkgs.nixlore.dev> <238058.rc1243484634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238058#discussion_r1245572058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

Yeah, that doesn't reflect how we do things.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libsass: init at 0.20.1
Date: Sun, 18 Oct 2020 09:55:46 +0000
Message-ID: <100521.rc507069523@nixpkgs.nixlore.dev>
In-Reply-To: <100521.rc506967174@nixpkgs.nixlore.dev>
References: <100521@nixpkgs.nixlore.dev> <100521.rc506967174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100521#discussion_r507069523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsass/default.nix b/pkgs/development/python-modules/libsass/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, pythonPackages, fetchFromGitHub, libsass, six }:
> +
> +pythonPackages.buildPythonPackage rec {

I used an application file outside of pythonmodules as a template. Thanks.

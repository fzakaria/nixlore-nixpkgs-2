From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 27 Mar 2022 20:49:56 +0000
Message-ID: <120479.rc835960753@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc787766462@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc787766462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r835960753
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, python3Packages
> +, fetchFromGitHub
> +, setuptools
> +}:
> +
> +with python3Packages; buildPythonPackage rec {

0798ca73cc71c98e1fe0b580a3b2a95289d5e969

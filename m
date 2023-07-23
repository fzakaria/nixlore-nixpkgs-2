From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Sun, 23 Jul 2023 19:22:42 +0000
Message-ID: <244461.rc1271546513@nixpkgs.nixlore.dev>
In-Reply-To: <244461.rc1269214706@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.rc1269214706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1271546513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -56,16 +56,14 @@ in buildPythonPackage (rec {
>      # Patching of numpy.distutils is needed to prevent it from undoing the
>      # patch to distutils.
>      ./numpy-distutils-C++.patch
> -  ]
> -  ++ lib.optionals stdenv.cc.isClang [
> +

I think I mistook this PR for the original and not the cleanup, upsi, sorry

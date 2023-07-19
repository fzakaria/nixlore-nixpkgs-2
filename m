From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: fix failing tests and clang 16
Date: Wed, 19 Jul 2023 08:48:12 +0000
Message-ID: <244250.rc1267758620@nixpkgs.nixlore.dev>
In-Reply-To: <244250.patch.4f923aa46c86@nixpkgs.nixlore.dev>
References: <244250@nixpkgs.nixlore.dev> <244250.patch.4f923aa46c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244250#discussion_r1267758620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -54,6 +56,23 @@ in buildPythonPackage rec {
>      # Patching of numpy.distutils is needed to prevent it from undoing the
>      # patch to distutils.
>      ./numpy-distutils-C++.patch

We probably don't want to include the other patches based on distutils

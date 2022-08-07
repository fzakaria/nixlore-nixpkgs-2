From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx-fortran: init at unstable-2022-03-02
Date: Sun, 07 Aug 2022 00:39:36 +0000
Message-ID: <181271.rc939590042@nixpkgs.nixlore.dev>
In-Reply-To: <181271.patch.10484091c916@nixpkgs.nixlore.dev>
References: <181271@nixpkgs.nixlore.dev> <181271.patch.10484091c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181271#discussion_r939590042
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, numpy
> +, sphinx
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-fortran";
> +  version = "1.1.1";

This version does not match the commit message nor the PR title.

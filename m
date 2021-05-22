From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 17:14:52 +0000
Message-ID: <123948.rc637428167@nixpkgs.nixlore.dev>
In-Reply-To: <123948.rc637409371@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.rc637409371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637428167
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix b/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
> @@ -0,0 +1,29 @@
> +{ lib, octave, python3Packages }:
> +
> +with python3Packages;
> +
> +buildPythonPackage rec {
> +  pname = "octave_kernel";

Are you sure about this? I noticed that a number of the packages in `python-packages.nix` still have underscores. It seems good to stay consistent with the Python module name, which has the underscore

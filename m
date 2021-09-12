From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Sun, 12 Sep 2021 00:37:06 +0000
Message-ID: <137038.rc706712441@nixpkgs.nixlore.dev>
In-Reply-To: <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r706712441
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -44,35 +48,29 @@ buildPythonPackage rec {
> [...]
> -      --deselect=skimage/data/test_data.py::test_skin \
> -      --deselect=skimage/data/tests/test_data.py::test_skin \
> -      --deselect=skimage/io/tests/test_io.py::test_imread_http_url \
> -      --deselect=skimage/restoration/tests/test_rolling_ball.py::test_ndim \
> -      --pyargs skimage
>    '';
>  
> +  disabledTestPaths = [

Didn't know about the disabledTestPaths option... neat!

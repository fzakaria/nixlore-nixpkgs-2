From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tf-models-official: init at 2.4.0
Date: Tue, 15 Jun 2021 00:34:21 +0000
Message-ID: <126898.rc651364670@nixpkgs.nixlore.dev>
In-Reply-To: <126898.rc651363825@nixpkgs.nixlore.dev>
References: <126898@nixpkgs.nixlore.dev> <126898.rc651363825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126898#discussion_r651364670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-addons/default.nix b/pkgs/development/python-modules/tensorflow-addons/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    TF_CXX11_ABI_FLAG = "0";
> +    TF_HEADER_DIR = "${tensorflow.out}/lib/python3.8/site-packages/tensorflow/include/";
> +    TF_SHARED_LIBRARY_DIR = "${tensorflow.out}/lib/python3.8/site-packages/tensorflow/";
> +    TF_SHARED_LIBRARY_NAME = "libtensorflow_framework.so.2";
> +
> +    buildAttrs = {
> +      preBuild = ''
> +        patchShebangs .

Seems like a side-quest until we can get the package to build.

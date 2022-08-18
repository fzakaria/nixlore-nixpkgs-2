From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Thu, 18 Aug 2022 17:43:05 +0000
Message-ID: <181972.rc949427037@nixpkgs.nixlore.dev>
In-Reply-To: <181972.r1077759509@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev> <181972.r1077759509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#discussion_r949427037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/common.nix b/pkgs/development/python-modules/scikit-image/common.nix
> @@ -0,0 +1,116 @@
> [...]
> +, pillow
> +, pywavelets
> +, dask
> +, cloudpickle
> +, imageio
> +, tifffile
> +, pytestCheckHook
> +, doCheck ? false

Please remove this flag and use overwrites.

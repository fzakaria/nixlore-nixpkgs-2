From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhocon: 0.3.53 -> 0.3.58
Date: Thu, 15 Jul 2021 19:57:09 +0000
Message-ID: <130158.rc670765499@nixpkgs.nixlore.dev>
In-Reply-To: <130158.rc669540814@nixpkgs.nixlore.dev>
References: <130158@nixpkgs.nixlore.dev> <130158.rc669540814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130158#discussion_r670765499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
> @@ -1,38 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "pyhocon" ];
>  
>    meta = with lib; {
>      homepage = "https://github.com/chimpler/pyhocon/";
>      description = "HOCON parser for Python";
> -    # Long description copied from
> -    # https://github.com/chimpler/pyhocon/blob/55a9ea3ebeeac5764bdebebfbeacbf099f64db26/setup.py
> -    # (the tip of master as of 2019-03-24).

That is literally the description on https://pypi.org/project/pyhocon/

We normally don't quote those things. The description might be adapted over time or changed to follow NixOS standards. Having a 3 line comment about this is unnecessary and just noise.

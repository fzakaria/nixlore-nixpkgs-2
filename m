From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhocon: 0.3.53 -> 0.3.58
Date: Wed, 14 Jul 2021 19:23:37 +0000
Message-ID: <130158.rc669889690@nixpkgs.nixlore.dev>
In-Reply-To: <130158.rc669540814@nixpkgs.nixlore.dev>
References: <130158@nixpkgs.nixlore.dev> <130158.rc669540814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130158#discussion_r669889690
X-GitHub-Login: fabaff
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

I don't get why we should keep the comment. It seems to be the same source as for the other details, e.g. the same URL where the source is coming. 

I haven't seen any other derivation that is doing this.

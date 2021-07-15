From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhocon: 0.3.53 -> 0.3.58
Date: Thu, 15 Jul 2021 10:48:10 +0000
Message-ID: <130158.rc670351294@nixpkgs.nixlore.dev>
In-Reply-To: <130158.rc669540814@nixpkgs.nixlore.dev>
References: <130158@nixpkgs.nixlore.dev> <130158.rc669540814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130158#discussion_r670351294
X-GitHub-Login: chreekat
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

Well, I can tell you why I put it there in the first place. The long description is a verbatim quote, and as a diligent author, I cited it. Doing so reflects well on me and it's useful information anyway. If other packages are using verbatim quotes, perhaps they should cite them as well. 

I'd like to turn the question around, though. How does removing this citation help you achieve a version bump?

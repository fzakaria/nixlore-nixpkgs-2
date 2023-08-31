From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.datasets: 2.12.0 -> 2.14.4
Date: Thu, 31 Aug 2023 01:06:06 +0000
Message-ID: <252434.rc1310988421@nixpkgs.nixlore.dev>
In-Reply-To: <252434.patch.3810cb56813c@nixpkgs.nixlore.dev>
References: <252434@nixpkgs.nixlore.dev> <252434.patch.3810cb56813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252434#discussion_r1310988421
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "datasets";
> -  version = "2.12.0";
> +  version = "2.14.4";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/huggingface/datasets/blob/53d55f33bfac9febb0c355e136f2847e5f3e3b53/setup.py#L265

Besides this, LGTM.

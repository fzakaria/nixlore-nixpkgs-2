From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torchvision-bin: 0.9.1 -> 0.10.0
Date: Wed, 15 Sep 2021 07:15:09 +0000
Message-ID: <135874.rc708904608@nixpkgs.nixlore.dev>
In-Reply-To: <135874.rc707890353@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev> <135874.rc707890353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874#discussion_r708904608
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/binary-hashes.nix b/pkgs/development/python-modules/torchvision/binary-hashes.nix
> @@ -3,20 +3,41 @@
> [...]
> -    name = "torchvision-${version}-cp39-cp39-linux_x86_64.whl";
> -    url = "https://download.pytorch.org/whl/cu111/torchvision-${version}%2Bcu111-cp39-cp39-linux_x86_64.whl";
> -    hash = "sha256-pzR7TBE+WcAmozskoeOVBuMkGJf9tvsaXsUkTcu86N8=";
> +  "0.10.0" = {
> +    x86_64-linux-37 = {
> +      name = "torchvision-0.10.0-cp37-cp37m-linux_x86_64.whl";
> +      url = "https://download.pytorch.org/whl/cu111/torchvision-0.10.0%2Bcu111-cp37-cp37m-linux_x86_64.whl";
> +      sha256 = "1kh6zrid4jv2qh1fpgnghsy2p0k5dc9pmk90484bdziskn313j68";

We have PyTorch 1.9.0:

https://github.com/NixOS/nixpkgs/blob/a3bf844c4781244c989c3367192c8b62eff50431/pkgs/development/python-modules/pytorch/bin.nix#L21
https://github.com/NixOS/nixpkgs/blob/a3bf844c4781244c989c3367192c8b62eff50431/pkgs/development/python-modules/pytorch/default.nix#L120

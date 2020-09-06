From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build after upgrade to PyTorch 1.6
Date: Sun, 06 Sep 2020 06:45:43 +0000
Message-ID: <97261.rc484030016@nixpkgs.nixlore.dev>
In-Reply-To: <97261.patch.0223525336ac@nixpkgs.nixlore.dev>
References: <97261@nixpkgs.nixlore.dev> <97261.patch.0223525336ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97261#discussion_r484030016
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -19,6 +19,12 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy protobuf six ];
>  
> +  # apparently torch API changed a bit at 1.6

Thanks for fixing this!

Could you file an upstream issue (if there isn't one already) and then add the URL of the issue here? It will make it easier in the future to track the status of PyTorch 1.6.0 support.

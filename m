From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Wed, 11 Aug 2021 22:11:29 +0000
Message-ID: <133539.rc687230264@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc687222628@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc687222628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r687230264
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/POT/default.nix b/pkgs/development/python-modules/POT/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, autograd
> +, pytestCheckHook
> +, enableDimensionalityReduction ? false
> +, enableGPU ? false
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "POT";

Thanks a lot, missed that rule for `pname`!

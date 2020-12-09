From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformers: 4.0.0 -> 4.0.1
Date: Wed, 09 Dec 2020 19:26:34 +0000
Message-ID: <106474.rc539583998@nixpkgs.nixlore.dev>
In-Reply-To: <106474.rc539580636@nixpkgs.nixlore.dev>
References: <106474@nixpkgs.nixlore.dev> <106474.rc539580636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106474#discussion_r539583998
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -18,13 +18,13 @@
>  
>  buildPythonPackage rec {
>    pname = "transformers";
> -  version = "4.0.0";
> +  version = "4.0.1";

Thanks! I also removed the unused `boto3` argument.

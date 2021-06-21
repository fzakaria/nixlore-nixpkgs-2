From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set minor updates
Date: Mon, 21 Jun 2021 12:48:43 +0000
Message-ID: <127419.rc655346255@nixpkgs.nixlore.dev>
In-Reply-To: <127419.rc655343911@nixpkgs.nixlore.dev>
References: <127419@nixpkgs.nixlore.dev> <127419.rc655343911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127419#discussion_r655346255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/billiard/default.nix b/pkgs/development/python-modules/billiard/default.nix
> @@ -2,22 +2,19 @@
> [...]
>    disabled = isPyPy;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0spssl3byzqsplra166d59jx8iqfxyzvcbx7vybkmwr5ck72a5yr";
> +    sha256 = "0ismj2p8c66ykpss94rs0bfra5agxxmljz8r3gaq79r8valfb799";
>    };
> -  patches = [(fetchpatch {

Fixed in https://github.com/NixOS/nixpkgs/pull/127419/commits/7d9db0318371adb4f9770f83802dc15b233b731e, will be squashed into https://github.com/NixOS/nixpkgs/pull/127419/commits/4c229018efb2d2c5f20f10f0bceefdf565d5448a before merge.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 10:09:25 +0000
Message-ID: <240007.rc1254227518@nixpkgs.nixlore.dev>
In-Reply-To: <240007.patch.3b29138b2545@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.patch.3b29138b2545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254227518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-eth-sig-utils/default.nix b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
> @@ -40,5 +40,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/rmeissner/py-eth-sig-utils";
>      license = licenses.mit;
>      maintainers = with maintainers; [ SuperSandro2000 ];
> +    # TODO: upstream is stale and doesn't not work with the new `eth-abi` package any more.

👍🏼

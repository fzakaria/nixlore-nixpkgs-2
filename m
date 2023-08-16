From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.tiler: unpin setuptools-scm dependency
Date: Wed, 16 Aug 2023 05:40:36 +0000
Message-ID: <248949.rc1295401536@nixpkgs.nixlore.dev>
In-Reply-To: <248949.rc1294317790@nixpkgs.nixlore.dev>
References: <248949@nixpkgs.nixlore.dev> <248949.rc1294317790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248949#discussion_r1295401536
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiler/default.nix b/pkgs/development/python-modules/tiler/default.nix
> @@ -17,8 +20,19 @@ buildPythonPackage rec {
> [...]
> +      hash = "sha256-TMr3LJtiKUxJv2pAzAd8CWs3AtWsF0YS79NzKBN5TKM=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    setuptools-scm
> +    wheel

Thanks for the clarification!
I'll take another look at your amazing work in light of this.

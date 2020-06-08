From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.19.1 -> 0.20.0
Date: Mon, 08 Jun 2020 19:17:24 +0000
Message-ID: <89415.rc436943172@nixpkgs.nixlore.dev>
In-Reply-To: <89415.patch.66fd218bac88@nixpkgs.nixlore.dev>
References: <89415@nixpkgs.nixlore.dev> <89415.patch.66fd218bac88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89415#discussion_r436943172
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -1,59 +1,74 @@
> [...]
> -             "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
> -           ];
> -    sha256 = "f2591d555b8e8c2e1bd780e40d53a91e165d8b3c7e0391ae2d24a0c0f23a7cc0";
> +    urls = [
> +      "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
> +      "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
> +    ];
> +    sha256 = "ec5a2358ee868d845115dc4fc3ed631ff063c57d5e0a713562d083c5c45efb28";

I've verified the "ec5a2358ee868d845115dc4fc3ed631ff063c57d5e0a713562d083c5c45efb28" hash is properly signed in https://bitcoincore.org/bin/bitcoin-core-0.20.0/SHA256SUMS.asc

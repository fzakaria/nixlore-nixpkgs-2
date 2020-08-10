From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.20.0 -> 0.20.1
Date: Mon, 10 Aug 2020 17:51:30 +0000
Message-ID: <94480.rc468076512@nixpkgs.nixlore.dev>
In-Reply-To: <94480.patch.411c3186bb59@nixpkgs.nixlore.dev>
References: <94480@nixpkgs.nixlore.dev> <94480.patch.411c3186bb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94480#discussion_r468076512
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -40,7 +36,7 @@ stdenv.mkDerivation rec {
>        "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>        "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>      ];
> -    sha256 = "ec5a2358ee868d845115dc4fc3ed631ff063c57d5e0a713562d083c5c45efb28";
> +    sha256 = "4bbd62fd6acfa5e9864ebf37a24a04bc2dcfe3e3222f056056288d854c53b978";

I have verified that this hash, `4bbd62fd6acfa5e9864ebf37a24a04bc2dcfe3e3222f056056288d854c53b978`, is signed by `Bitcoin Core binary release signing key`.

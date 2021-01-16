From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 16:02:01 +0000
Message-ID: <106837.rc558941203@nixpkgs.nixlore.dev>
In-Reply-To: <106837.patch.f324c9a0b616@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev> <106837.patch.f324c9a0b616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#discussion_r558941203
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -36,15 +37,16 @@ stdenv.mkDerivation rec {
>        "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>        "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>      ];
> -    sha256 = "4bbd62fd6acfa5e9864ebf37a24a04bc2dcfe3e3222f056056288d854c53b978";
> +    sha256 = "1a91202c62ee49fb64d57a52b8d6d01cd392fffcbef257b573800f9289655f37";

This hash matches the value signed by `Bitcoin Core binary release signing key` at https://bitcoincore.org/bin/bitcoin-core-0.21.0/SHA256SUMS.asc and I have verified the signature in that file.

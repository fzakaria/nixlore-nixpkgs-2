From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Mon, 30 Jan 2023 18:12:22 +0000
Message-ID: <206150.r1275407854@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#pullrequestreview-1275407854
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Python 3.11 Eth-hash will fix itself from upstream so this is not a concern for this PR https://github.com/ethereum/eth-hash/commit/176089f841a8d167f1829f7fd3aed1eb9d9a9a2f

The Haskell `libsecp256k1` failure appears to be probabilistic.

---

Result of `nixpkgs-review pr 206150` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- electrum-ltc
- python310Packages.bip_utils
- python311Packages.bip_utils

  5 packages failed to build:

- python311Packages.cairo-lang
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.web3

  28 packages built:

- echidna
- electron-cash
- electrum
- electrum-grs
- haskellPackages.bitcoin-scripting
- haskellPackages.haskoin-core
- haskellPackages.haskoin-node
- haskellPackages.haskoin-store-data
- haskellPackages.hevm
- haskellPackages.libsecp256k1
- haskellPackages.secp256k1-haskell
- jami-client
- jami-daemon
- libbitcoin
- libbitcoin-client
- libbitcoin-explorer
- libbitcoin-network
- libbitcoin-protocol
- python310Packages.cairo-lang
- python310Packages.coincurve
- python310Packages.eth-account
- python310Packages.eth-keyfile
- python310Packages.eth-keys
- python310Packages.secp256k1
- python310Packages.web3
- python311Packages.coincurve
- python311Packages.secp256k1
- secp256k1

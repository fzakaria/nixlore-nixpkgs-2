From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Wed, 13 Apr 2022 10:34:35 +0000
Message-ID: <161162.c1097892018@nixpkgs.nixlore.dev>
In-Reply-To: <161162@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#issuecomment-1097892018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 161162` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- appleseed: log was empty
- masari: plain log <https://termbin.com/3t3v>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/4995e45b2b5ebec616530f93eba9fd95/raw/index.html>
- osl: plain log <https://termbin.com/wt7o>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/8f3468c1e8a9746b4372ca49da6473b1/raw/index.html>
- python310Packages.appleseed: log was empty
- python310Packages.boost169: plain log <https://termbin.com/di41>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/8d7a8741e85e1af08eaf7f4858f54f3a/raw/index.html>
- sourcetrail: log was empty

  3 packages failed to build and are new build failures:

- (python39Packages.appleseed): log was empty
- mongodb-4_0: plain log <https://termbin.com/bxv1x>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/6eeb8a4bd5b328f5d3b5086f860cc42f/raw/index.html>
- mongodb-4_2: plain log <https://termbin.com/mkcr>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/66b4fce7bbe4a726cdadc377f2f7a966/raw/index.html>

38 packages built:

- SkypeExport
- arc_unpacker
- bitcoin-abc
- bitcoin-classic
- bitcoin-gold
- bitcoind-abc
- bitcoind-classic
- bitcoind-gold
- boost165
- boost166
- boost168
- boost169 (boost16x)
- clfft
- cpp-netlib
- dogecoin
- dogecoind
- ethminer (ethminer-cuda)
- ethminer-free
- foundationdb (foundationdb61)
- freecad
- freeorion
- ispike
- mirtk
- mozart2
- performous
- pokerth
- pokerth-server
- python310Packages.foundationdb61
- python39Packages.boost169
- python39Packages.foundationdb61
- starspace
- sumokoin
- swift-im
- twister
- vertcoin
- vertcoind
- xtreemfs
- yafaray-core

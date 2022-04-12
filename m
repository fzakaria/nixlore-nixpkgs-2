From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Tue, 12 Apr 2022 13:22:08 +0000
Message-ID: <161162.c1096721985@nixpkgs.nixlore.dev>
In-Reply-To: <161162@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#issuecomment-1096721985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 161162` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- rapcad

  6 packages failed to build and already failed to build on hydra master:

- appleseed: log was empty
- masari: plain log <https://termbin.com/yrrl>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/3762f1caf8da5bb4067817e17876d7fc/raw/index.html>
- osl: plain log <https://termbin.com/9713>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/97245b0f7c03e61bd8a5568dc8a30abd/raw/index.html>
- python310Packages.appleseed: log was empty
- python310Packages.boost169: plain log <https://termbin.com/fj4s>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/1b4d6346920fe68623ef560aefd8ab27/raw/index.html>
- sourcetrail: log was empty

  19 packages failed to build and are new build failures:

- amarok: log was empty
- (amarok-kf5): log was empty
- (python39Packages.appleseed): log was empty
- boost155: plain log <https://termbin.com/31lq>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/ac19dc1276f3b14242389c644ee9ca75/raw/index.html>
- boost159: plain log <https://termbin.com/7j79>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/b29429364d6bb18729ae06311124454a/raw/index.html>
- (boost15x): log was empty
- boost160: plain log <https://termbin.com/y5fie>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e700d9302f470f36ccfe072f2108a51a/raw/index.html>
- cqrlog: log was empty
- globulation2: log was empty
- mongodb: log was empty
- (mongodb-3_4): log was empty
- mongodb-3_6: log was empty
- mongodb-4_0: plain log <https://termbin.com/20c7>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/42635019aa7a4f8d4cdbf9d5101baa31/raw/index.html>
- mongodb-4_2: plain log <https://termbin.com/94c9>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/cbe0b3e84b4a2278889543e7abea67ba/raw/index.html>
- mysql57: log was empty
- percona-xtrabackup_2_4: log was empty
- qpid-cpp: log was empty
- spring: log was empty
- springLobby: log was empty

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

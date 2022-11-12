From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: mark broken as the library / binary doesn't work
Date: Sat, 12 Nov 2022 09:49:02 +0000
Message-ID: <200748.c1312440371@nixpkgs.nixlore.dev>
In-Reply-To: <200748@nixpkgs.nixlore.dev>
References: <200748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200748#issuecomment-1312440371
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
DYLD_LIBRARY_PATH=/nix/store/fr5y4aaixfr0p81c155jbrkzyscqpnbg-xrootd-5.5.0/lib/ xrdcp root://eospublic.cern.ch//eos/opendata/cms/Run2011A/ElectronHad/AOD/12Oct2013-v1/20001/001F9231-F141-E311-8F76-003048F00942.root .
```
works here.

@ShamrockLee Maybe try slapping a makeWrapper on this one?

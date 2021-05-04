From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Tue, 04 May 2021 07:07:53 +0000
Message-ID: <121655.c831728224@nixpkgs.nixlore.dev>
In-Reply-To: <121655@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#issuecomment-831728224
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121655` at 223f5127 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built successfully:

- haskellPackages.hledger
- haskellPackages.hledger-diff
- haskellPackages.hledger-iadd
- haskellPackages.hledger-interest
- haskellPackages.hledger-lib
- haskellPackages.hledger-stockquotes
- haskellPackages.hledger-ui
- haskellPackages.hledger-web
- hledger
- hledger-iadd
- hledger-interest
- hledger-ui
- hledger-web
- ledger-autosync
- python38Packages.ofxclient
- python38Packages.ofxparse
- python39Packages.ofxclient
- python39Packages.ofxparse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ofxparse/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```

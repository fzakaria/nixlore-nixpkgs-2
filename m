From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: 1.0.6.8 -> 1.0.7.0
Date: Thu, 11 Mar 2021 22:35:37 +0000
Message-ID: <115954.c797095607@nixpkgs.nixlore.dev>
In-Reply-To: <115954@nixpkgs.nixlore.dev>
References: <115954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115954#issuecomment-797095607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- btcpayserver

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

btcpayserver:

warning: unused-argument
Unused argument: `writeScript`.
Near pkgs/applications/blockchains/btcpayserver/default.nix:2:39:
```
  |
2 |   dotnetPackages, dotnetCorePackages, writeScript, bash
  |                                       ^
```
warning: unused-argument
Unused argument: `bash`.
Near pkgs/applications/blockchains/btcpayserver/default.nix:2:52:
```
  |
2 |   dotnetPackages, dotnetCorePackages, writeScript, bash
  |                                                    ^
```

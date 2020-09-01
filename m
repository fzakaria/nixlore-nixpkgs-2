From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Tue, 01 Sep 2020 19:11:39 +0000
Message-ID: <96861.c685076529@nixpkgs.nixlore.dev>
In-Reply-To: <96861@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#issuecomment-685076529
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs isn't allowed to do import-from-derivation

```
cannot import '/nix/store/pa1555ank7g9axm8sp1frxnwg0xgalkk-source', since path '/nix/store/rddska8812a53ryzll92si5iks019q9a-source.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/pkgs/applications/networking/xtreme-download-manager/default.nix:10:13
```

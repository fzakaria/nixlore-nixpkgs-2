From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make the bootsrap respect the contentAddressedByDefault setting
Date: Wed, 28 Apr 2021 10:37:31 +0000
Message-ID: <120993.c828350470@nixpkgs.nixlore.dev>
In-Reply-To: <120993@nixpkgs.nixlore.dev>
References: <120993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120993#issuecomment-828350470
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM but there is an eval error:
```
error: while evaluating the attribute 'constituents' of the derivation 'nixpkgs-21.05pre999999.14f66d6' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'test-bootstrap-tools' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/linux/make-bootstrap-tools.nix:240:5:
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/linux/bootstrap-tools/default.nix:1:1 called without required argument 'extraAttrs', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/linux/make-bootstrap-tools.nix:228:5
```

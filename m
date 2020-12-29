From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pivx: 4.1.1 -> 4.2.0
Date: Tue, 29 Dec 2020 04:21:34 +0000
Message-ID: <94546.c751941074@nixpkgs.nixlore.dev>
In-Reply-To: <94546@nixpkgs.nixlore.dev>
References: <94546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94546#issuecomment-751941074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94546` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pivx
- pivxd

post-installation fixup
gzipping man pages under /nix/store/7fdz2p1i4fx2h2r70i5c20ys6xch82ij-pivx-4.2.0/share/man/
strip is /nix/store/jp0bhf9dxx9n324hm24rr3nhcggib1f2-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fdz2p1i4fx2h2r70i5c20ys6xch82ij-pivx-4.2.0/bin
patching script interpreter paths in /nix/store/7fdz2p1i4fx2h2r70i5c20ys6xch82ij-pivx-4.2.0
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Running 203 test cases...
Running amount_to_denomination_test...
Running ZerocoinDenominationToValue_test...
Curremt Amount held = 241: 1*1 + 2*5 + 3*10 + 4*50 + 0*100 + 0*500 + 0*1000 + 0*5000 +
Curremt Amount held = 115: 0*1 + 1*5 + 1*10 + 2*50 + 0*100 + 0*500 + 0*1000 + 0*5000 +
Curremt Amount held = 245: 0*1 + 1*5 + 4*10 + 2*50 + 1*100 + 0*500 + 0*1000 + 0*5000 +
Curremt Amount held = 145: 0*1 + 1*5 + 4*10 + 2*50 + 0*100 + 0*500 + 0*1000 + 0*5000 +
Curremt Amount held = 245: 0*1 + 1*5 + 4*10 + 2*50 + 1*100 + 0*500 + 0*1000 + 0*5000 +
Spend v3 size: 218 bytes
Spend v4 (coin v2) size: 222 bytes
Spend v4 (coin v1) size: 148 bytes
unknown location:0: fatal error: in "rpc_tests/rpc_ban": std::runtime_error: JSON value is not an object as expected
test/rpc_tests.cpp:225: last checkpoint

*** 1 failure is detected in the test module "Pivx Test Suite"

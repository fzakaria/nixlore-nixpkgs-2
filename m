From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 21:54:37 +0000
Message-ID: <254813.r1645261818@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#pullrequestreview-1645261818
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module LGTM! Thanks for all your changes.

I am getting a FOD error now when I try to build the test - maybe it's what you're already looking into?

```console
$ nix build .#nixosTests.rosenpass
error: hash mismatch in fixed-output derivation '/nix/store/mnlhy02qvd8l9zxlx89sa95if1pzckdk-rosenpass-0.2.0-12-gb7a7684-vendor.tar.gz.drv':
         specified: sha256-PNJzMxTFzL1PQTyAfV43IIp/+8XTkbr+lgRxHDOKXUU=
            got:    sha256-mL5qYMZvYhKjcZRmzZenQbybQfcjjby8zvqLd4O1724=
error: 1 dependencies of derivation '/nix/store/bjavpaxbv0qndqzmbagyn2571j2hs5p3-rosenpass-0.2.0-12-gb7a7684.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qcyirykm608ra1fcppkbn25mw40v4nc2-nixos-test-driver-rosenpass.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i51bnmgzc2iq2jcifx6dr535asb3wzl6-vm-test-run-rosenpass.drv' failed to build
```

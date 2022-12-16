From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: 4.11.1 -> 4.13
Date: Fri, 16 Dec 2022 04:37:50 +0000
Message-ID: <204621.c1354193540@nixpkgs.nixlore.dev>
In-Reply-To: <204621@nixpkgs.nixlore.dev>
References: <204621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204621#issuecomment-1354193540
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR checked in test virtual mashine.
The test seems to break here because of an error related to nix-build:
```
error (ignored): error: cannot unlink '/tmp/nix-build-strace-6.0.drv-0/strace-6.0': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-openssl-3.0.7.drv-3/openssl-3.0.7/test': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-libbfd-2.38.drv-0/binutils-2.38/bfd': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-bison-3.8.2.drv-0/bison-3.8.2/tests/testsuite.dir/427': Directory not empty
error: derivation '/nix/store/y836wp9pgazqks9nhph5n1gym2vdigy8-nix-info.drv' requires non-existent output 'out' from input derivation '/nix/store/d57jszk5hqgmrhicdx9y5p8107sivm3k-findutils-4.9.0.drv'
```

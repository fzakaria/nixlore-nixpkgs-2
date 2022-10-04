From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 04 Oct 2022 23:13:10 +0000
Message-ID: <170919.c1267704873@nixpkgs.nixlore.dev>
In-Reply-To: <170919@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#issuecomment-1267704873
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 170919` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cyrus

  1 package failed to build:

- wslay
```
=======================================
   wslay 1.1.1: tests/test-suite.log
=======================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: main
==========

dyld[46531]: Library not loaded: '/nix/store/j82arv42js3p0s4m6mbmbzbb6d95lz54-wslay-1.1.1/lib/libwslay.0.dylib'
  Referenced from: '/private/tmp/nix-build-wslay-1.1.1.drv-0/wslay-1.1.1/tests/main'
  Reason: tried: '/nix/store/j82arv42js3p0s4m6mbmbzbb6d95lz54-wslay-1.1.1/lib/libwslay.0.dylib' (no such file), '/usr/local/lib/libwslay.0.dylib' (no>
FAIL main (exit status: 134)
```

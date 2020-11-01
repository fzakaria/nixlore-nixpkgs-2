From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Sun, 01 Nov 2020 18:24:57 +0000
Message-ID: <101873.c720131201@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-720131201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Testing soljson via the fuzzer...(B
Commandline tests successful.
--> Running tests using  --evm-version homestead ...(B
Unable to find libevmone.so. Please provide the path using --vm <path>.
You can download it at
https://github.com/ethereum/evmone/releases/download/v0.4.1/evmone-0.4.1-linux-x86_64.tar.gz

--- SKIPPING ALL SEMANTICS TESTS ---

Running 4839 test cases...

0%   10   20   30   40   50   60   70   80   90   100%
|----|----|----|----|----|----|----|----|----|----|
*************************************************/solidity/test/boostTest.cpp(114): error: in "smtCheckerTests/operators/slice_default_end": Test expectation mismatch.
Expected result:
  Warning 4661: (221-253): BMC: Assertion violation happens here.
  Warning 4661: (257-289): BMC: Assertion violation happens here.
  Warning 4661: (293-326): BMC: Assertion violation happens here.
Obtained result:
  Warning 1218: (293-326): CHC: Error trying to invoke SMT solver.
  Warning 4661: (221-253): BMC: Assertion violation happens here.
  Warning 4661: (257-289): BMC: Assertion violation happens here.
  Warning 4661: (293-326): BMC: Assertion violation happens here.

**

*** 1 failure is detected in the test module "SolidityTests"

error: build of '/nix/store/p2r8dyspz8hlinn9jhca9nhkhrz2856l-solc-0.7.4.drv' on 'ssh://server' failed: error: --- Error --- nix-store
builder for '/nix/store/p2r8dyspz8hlinn9jhca9nhkhrz2856l-solc-0.7.4.drv' failed with exit code 1
builder for '/nix/store/p2r8dyspz8hlinn9jhca9nhkhrz2856l-solc-0.7.4.drv' failed with exit code 1
error: build of '/nix/store/p2r8dyspz8hlinn9jhca9nhkhrz2856l-solc-0.7.4.drv' failed
```

From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14}: Disable tests on RISC-V
Date: Thu, 02 Feb 2023 01:04:24 +0000
Message-ID: <211728.c1412998392@nixpkgs.nixlore.dev>
In-Reply-To: <211728@nixpkgs.nixlore.dev>
References: <211728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211728#issuecomment-1412998392
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With LLVM 15, all tests passed just fine on RISC-V :tada: I'll build test more packages and open a separate PR to change the default LLVM version.

```
running tests
check flags: -j4 check-all
[1/2] Preparing lit tests
[1/2] Running all regression tests
-- Testing: 43965 tests, 4 workers --

Testing Time: 7874.56s
  Skipped          :     8
  Unsupported      :  1973
  Passed           : 48212
  Expectedly Failed:   172
checkPhase completed in 2 hours 12 minutes 0 seconds
```

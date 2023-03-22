From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Wed, 22 Mar 2023 18:38:21 +0000
Message-ID: <222220.c1480077680@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1480077680
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I just skipped that test on Darwin in #194634: https://github.com/NixOS/nixpkgs/pull/194634/commits/0ee52512f0fd4f5b675ba9f742a300b50adf27d3 (this commit also has a fix for the `HostTest/getMacOSHostVersion` failure you're seeing). In retrospect I probably should have only skipped the test on `aarch64` Darwin..

Upstream has indeed correctly gated this test in LLVM16+: https://github.com/llvm/llvm-project/commit/3716851a84f2b4aac8afa08b2003b19cab166100.

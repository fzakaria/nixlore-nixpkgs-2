From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Wed, 22 Mar 2023 18:39:18 +0000
Message-ID: <222220.c1480078742@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1480078742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I just skipped that test on Darwin in #194634: [0ee5251](https://github.com/NixOS/nixpkgs/commit/0ee52512f0fd4f5b675ba9f742a300b50adf27d3) (this commit also has a fix for the `HostTest/getMacOSHostVersion` failure you're seeing).
> 
> Upstream has indeed correctly gated this test in LLVM16+: [llvm/llvm-project@3716851](https://github.com/llvm/llvm-project/commit/3716851a84f2b4aac8afa08b2003b19cab166100).

Thanks for the details. We only need to do the same then, @alyssais.

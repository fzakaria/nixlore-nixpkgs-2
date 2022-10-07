From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 20:49:20 +0000
Message-ID: <194634.c1272076446@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272076446
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/194634/commits/ab9d3df63862da93d8a229ea379efb7b50e8692b, `libcxx-abi` (and the rest of `llvmPackages_15`) builds fine on `aarch64-linux` as well as `x86_64-linux`. Darwin is now hitting an unrelated issue in compiler-rt; I'll tackle that next.

After that:
  - [x] `lldb-manpages` https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990452271
  - [x] the skipped LLVM lit tests https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990348787

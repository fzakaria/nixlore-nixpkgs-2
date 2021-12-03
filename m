From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.llvm: fix llvm-config-native with static libs
Date: Fri, 03 Dec 2021 03:55:12 +0000
Message-ID: <148367.r822231709@nixpkgs.nixlore.dev>
In-Reply-To: <148367@nixpkgs.nixlore.dev>
References: <148367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148367#pullrequestreview-822231709
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked that cross-compilation now works fine in [my LLVM 12 project](https://git.m-labs.hk/M-Labs/nac3/) with this patch, and some LLVM 13 programs (lld, rustc, cargo) are still OK.
Anything else I should test?

Reviewed-by: sbourdeauducq <sbourdeauducq@users.noreply.github.com>

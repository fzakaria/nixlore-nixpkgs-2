From: "TheNightmanCodeth" <TheNightmanCodeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Sat, 14 Sep 2024 20:31:51 +0000
Message-ID: <256956.c2351143479@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-2351143479
X-GitHub-Login: TheNightmanCodeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: sorry all -- got my branches crossed. The fix is in master.

Trying to get involved and help where I can, still very new so apologies if this is stupid.

I'm getting `clang-15-unwrapped: error: unsupported option '-fzero-call-used-regs=used-gpr' for target 'aarch64-unknown-linux-gnu` on my machine. It looks like adding `zerocallusedregs` to `hardeningDisable` in compiler/default.nix gets me passed that, but I'm not sure if that's really the correct solution. (also not familiar enough with the syntax to refactor it to isDarwin or isAarch64-linux)

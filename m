From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_{10..13}: backport gcc-13 fixes
Date: Tue, 30 May 2023 19:14:12 +0000
Message-ID: <234957.c1568945902@nixpkgs.nixlore.dev>
In-Reply-To: <234957@nixpkgs.nixlore.dev>
References: <234957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234957#issuecomment-1568945902
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I built all of `5..13`. Don't know why older version don't fail.

Ah, my bad; `void CleanupOnSignal(uintptr_t Context);` was added to `Signals.h` in LLVM 10: https://github.com/llvm/llvm-project/commit/a1f16998f371870ca4da8b3c00a093c607a36ddd

From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13.clang: revert D100879 and re-enable jemalloc for firefox
Date: Tue, 14 Dec 2021 21:30:56 +0000
Message-ID: <148107.c994034690@nixpkgs.nixlore.dev>
In-Reply-To: <148107@nixpkgs.nixlore.dev>
References: <148107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148107#issuecomment-994034690
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this to release 21.05 and 21.11 thinking ?

I have not known that 21.05 also have LLVM 13. But it seems only `chromium` uses it and it doesn't use `jemalloc` together. There should be no packages affected by the issue. Well, applying the fix should still be good.

21.11 should include this. But let's make this get `staging` first.

From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Mon, 21 Aug 2023 12:09:31 +0000
Message-ID: <246577.c1686210053@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1686210053
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius please take another look, I've addressed your question.

> @pwaller Are those changes unique to LLVM16 or do they make sense for:
> 
> (a) LLVM git (b) LLVM 15?

I've applied the changes to LLVM git and LLVM 15. `pkgsLLVM.hello` builds and runs for both of those now. Some downstream C++ stuff is broken which I have not investigated since it works for LLVM 16.

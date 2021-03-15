From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should ghcWithPackages withLLVM default to true on platforms where ghc requires llvm?
Date: Mon, 15 Mar 2021 01:03:38 +0000
Message-ID: <116235.c799022766@nixpkgs.nixlore.dev>
In-Reply-To: <116235@nixpkgs.nixlore.dev>
References: <116235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116235#issuecomment-799022766
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 This sounds reasonable to me, although I don't know anything about aarch64.

> GHC on aarch64 requires the llvm executables opt and llc to compile things

If this is for compiling _anything_, I'm quite surprised that `withLLVM` is not set to to true by default then, as you suggest.

It would be great to hear from other aarch64 users.  Maybe @domenkozar or @vcunat (they've participated in issues before for Haskell on aarch64)?

Someone else who would probably immediately know the answer to this is @bgamari or @angerman (since I'm pretty sure they are both intimately familiar with GHC on aarch64).

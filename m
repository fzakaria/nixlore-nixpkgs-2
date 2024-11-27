From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Wed, 27 Nov 2024 13:58:08 +0000
Message-ID: <231537.c2503948491@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2503948491
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RISC-V Native Code Generator was [recently merged](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13105) and a wiki exists explaining a [cross compile environment using Nix](https://gitlab.haskell.org/ghc/ghc/-/wikis/RISCV64/RISCV64-Nix-cross-environment-(hacky)). Is this "ready enough" for the Nixpkgs GHC maintainer(s) to start working on this?

Edit: Alexandre was able to build a native RISC-V GHC compiler ([ref](https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2335980804)). Now I'm wondering, is removing that `throw` statement all we need to do to resolve this?

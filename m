From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A call for Darwin maintainers
Date: Fri, 20 Jan 2023 17:04:21 +0000
Message-ID: <145230.c1398673168@nixpkgs.nixlore.dev>
In-Reply-To: <145230@nixpkgs.nixlore.dev>
References: <145230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145230#issuecomment-1398673168
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really need help with maintaining GHC, two issues are blocking a lot of packages:

- https://github.com/NixOS/nixpkgs/issues/140774: the problem here is that dead code elimination in GHC isn't as good as on Linux, so we need to rewrite the Cabal patch to be maintainable
- https://github.com/NixOS/nixpkgs/issues/149692 here the linker segfaults, I've tried pinning a newer llvmPackages stdenv, but seems like linker always stays from llvmPackages_11.

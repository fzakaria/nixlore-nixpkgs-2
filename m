From: "blucoat" <blucoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Haskell packages depend on GHC and GCC
Date: Sat, 12 Aug 2023 19:31:14 +0000
Message-ID: <248620.c1676067818@nixpkgs.nixlore.dev>
In-Reply-To: <248620@nixpkgs.nixlore.dev>
References: <248620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248620#issuecomment-1676067818
X-GitHub-Login: blucoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification.  I think I was imagining that Haskell worked a bit like e.g. C, where the standard library is packaged separately from the compiler and dynamic libraries don't need to depend on the compiler.  I'll look into `justStaticExecutables` and `enableSeparateBinOutput`; one of them will probably satisfy my needs.

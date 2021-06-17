From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker failures when building Haskell libraries on macos
Date: Thu, 17 Jun 2021 16:23:17 +0000
Message-ID: <126042.c863382185@nixpkgs.nixlore.dev>
In-Reply-To: <126042@nixpkgs.nixlore.dev>
References: <126042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126042#issuecomment-863382185
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, possibly after upgrading to Big Sur.

I had an instinct that this might be due to having a stdenv or a ghc built in a previous version, so I went ahead and recompiled everything from scratch. Result: Building ghc fails (`'clang' failed in phase 'Linker'. (Exit code: 1)`, `ld: library not found for -lHSterminfo-0.4.1.4`). I don't really know what to do with that information, but it's likely related.

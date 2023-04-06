From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get pkgsCross.wasi32.buildPackages.haskell.compiler.{ghc961,ghcHEAD} to work
Date: Thu, 06 Apr 2023 14:31:10 +0000
Message-ID: <220835.c1499159039@nixpkgs.nixlore.dev>
In-Reply-To: <220835@nixpkgs.nixlore.dev>
References: <220835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220835#issuecomment-1499159039
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some progress in #225000, but we'll need to somehow use LLVM >= 16 to compile GHC. As it turns out GHC upstream also has a custom fork of wasi-sdk which I hope we can avoid packaging.

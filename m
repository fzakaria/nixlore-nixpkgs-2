From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Mon, 03 Jun 2024 23:16:01 +0000
Message-ID: <208959.c2146280631@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-2146280631
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Actually that doesn't work when using template haskell so I still need a real fix.

The magic/hacky solution for static TemplateHaskell no longer works with GHC >= 9.6, probably due to Hadrian as well. Hence, we are using GHC 9.4 by default which has none of these problems.

We have some leads (https://github.com/NixOS/nixpkgs/issues/275304), but no solution has presented itself so far.

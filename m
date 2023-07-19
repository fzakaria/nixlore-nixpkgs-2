From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get pkgsCross.wasi32.buildPackages.haskell.compiler.{ghc961,ghcHEAD} to work
Date: Wed, 19 Jul 2023 16:53:22 +0000
Message-ID: <220835.c1642432178@nixpkgs.nixlore.dev>
In-Reply-To: <220835@nixpkgs.nixlore.dev>
References: <220835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220835#issuecomment-1642432178
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put https://github.com/NixOS/nixpkgs/pull/225000 on hold, since GHC requires an unreasonable amount of patches to its dependencies for the backend to work. The preparatory wasilibc update is at #241739, currently waiting on the failing `firefox-esr` to leave the rotation.

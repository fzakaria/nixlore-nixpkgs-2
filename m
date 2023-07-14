From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc962: fix build on Darwin after stdenv rework merge
Date: Fri, 14 Jul 2023 16:03:26 +0000
Message-ID: <243478.r1530562102@nixpkgs.nixlore.dev>
In-Reply-To: <243478@nixpkgs.nixlore.dev>
References: <243478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243478#pullrequestreview-1530562102
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The GHC issue also describes that it only affects 9.6 and above so far, so it perfectly matches `common-hadrian.nix`. Haven't done a test build.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

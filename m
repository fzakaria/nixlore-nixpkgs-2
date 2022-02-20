From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc921: use random_1_2_1 (and related fixes)
Date: Sun, 20 Feb 2022 00:03:36 +0000
Message-ID: <140144.c1046127719@nixpkgs.nixlore.dev>
In-Reply-To: <140144@nixpkgs.nixlore.dev>
References: <140144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140144#issuecomment-1046127719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known and expected as we are currently doing major work on the package set. Don't use the `haskell-updates` for any purpose other than nixpkgs development/maintenance work. It is specifically intended as a place where we can have a completely broken package set in order for it to be stabilized and merged into `master` which is what you should track instead (in most cases it's probably even better to track an appropriate channel, e.g. nixpkgs-unstable or nixos-unstable).

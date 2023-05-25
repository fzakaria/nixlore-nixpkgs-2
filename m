From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fft: unmark broken
Date: Thu, 25 May 2023 00:20:38 +0000
Message-ID: <233884.r1442912923@nixpkgs.nixlore.dev>
In-Reply-To: <233884@nixpkgs.nixlore.dev>
References: <233884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233884#pullrequestreview-1442912923
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` to regenerate the package set—your manual edit is not quite correct.

It's probably easier to target haskell-updates with this, 23.05 needs a backport anyways.

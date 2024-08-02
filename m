From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Fri, 02 Aug 2024 09:40:27 +0000
Message-ID: <238392.c2264981748@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-2264981748
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comment about dropping maintainership is not really related with this PR being stale, it's just that I'm not using Nix anymore, for other reasons.
I suspect more that it's just the huge number of PRs in nixpkgs that make this package ignored even though I've been posting about it 2 or 3 times in the "Already reviewed" thread on discourse. That issue is known and folks are trying to solve this.
But the point of this package was 1) while you have to build it, at least you don't have to write any recipe for it because the recipe is already written, and somehow figure out how to get Nix use your local packages, which combined with a rather bad documentation makes this a bit hard, and 2) the way I made this package was specifically done so that you don't touch your game assets, while all other methods I had seen so far told you to copy some files into your assets which I didn't like.
With that recipe you could just install the package, drop your assets into `~/.local/share/xash3d` and be done with it

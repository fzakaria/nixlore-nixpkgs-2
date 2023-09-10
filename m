From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-brunch: unbreak
Date: Sun, 10 Sep 2023 14:46:36 +0000
Message-ID: <254408.c1712833803@nixpkgs.nixlore.dev>
In-Reply-To: <254408@nixpkgs.nixlore.dev>
References: <254408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254408#issuecomment-1712833803
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andys8 Thanks for putting together this PR.

Just to be clear, this requires the hackage pin in Nixpkgs to be updated before `git-brunch` is expected to be working, right?  (So https://github.com/NixOS/nixpkgs/pull/249708 will have to be merged in, and then the follow-up `haskell-updates` PR will have to be open.)  Please make sure to ping us (or just me) to merge this in after the next PR is open if we forget.

Also, can you make sure to change the PR title and commit message to adhere to https://github.com/NixOS/nixpkgs/blob/688d95b6e6c1a1a0fb91be7b80bff228b20c8024/CONTRIBUTING.md#commit-conventions ?

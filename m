From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Thu, 09 Sep 2021 04:18:22 +0000
Message-ID: <137066.c915749499@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-915749499
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know very much about GHCJS, so I'm hesitant to merge this without at least a look-over from someone more knowledgeable about GHCJS.

Off the top of my head, I think @Ericson2314 and @angerman are both using GHCJS at their respective companies, so maybe they'd be able to give a good review.

--------------------------------------------

Also, @dfordivam we have a Hydra jobset for Haskell in `pkgs/top-level/release-haskell.nix`.  You might not want to do it in this PR (since it is already long), but at some point you may want to send a PR adding GHCJS to this jobset.  If you do this, you'll get pinged on our `haskell-updates` PRs if GHCJS ever stops compiling.  Here's an example of people being pinged for packages that have stopped compiling: https://github.com/NixOS/nixpkgs/pull/136589#issuecomment-913222765

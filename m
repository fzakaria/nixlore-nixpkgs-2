From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gitit: jailbreak
Date: Mon, 21 Dec 2020 04:17:21 +0000
Message-ID: <107274.r556120110@nixpkgs.nixlore.dev>
In-Reply-To: <107274@nixpkgs.nixlore.dev>
References: <107274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107274#pullrequestreview-556120110
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Is it possible to backport haskell-updates fixes to stable? If yes how?

Sort of.  When backporting changes, you'll also have to directly edit the `hackage-packages.nix` file, since it is not automatically regenerated on the release branches.

Feel free to also open a PR for that.  You don't necessarily have to wait for this PR to get merged.

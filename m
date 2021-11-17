From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hercules-ci-agent: 0.8.3 -> 0.8.4
Date: Wed, 17 Nov 2021 16:28:14 +0000
Message-ID: <146398.c971745694@nixpkgs.nixlore.dev>
In-Reply-To: <146398@nixpkgs.nixlore.dev>
References: <146398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146398#issuecomment-971745694
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

Three possibilities:

1. Your change to hackage-packages.nix exists exactly like that already in haskell-updates. Then you are probably save, but maybe merging into haskell-updates would still be less headache.
2. Your change to hackage-packages.nix does not exist in haskell-updates, then it will get reverted by the haskell-updates merge. (master would get merged into haskell-updates in the next few hours and the file would get regenerated based on old data before the merge.)
3. Your change to hackage-packages.nix exists slightly different in haskell-updates. Then this will create a merge conflict for our work flow, which I would call not acceptable, because it’s avoidable.

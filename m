From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sun, 27 Aug 2023 17:42:44 +0000
Message-ID: <251626.c1694723422@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694723422
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. It's good news/bad news.

**Good news**: Thanks to @cdepillabout's contribution, I've pushed a new version to hackage that renames the binary at source. This simplifies this PR drastically.

**Bad news**: Before bumping my post on Discourse we'll need to wait for the next run of the update-hackage maintenance script, then wait for the merge of haskell-updates to master and then for a nixpkgs-unstable build. It's temping to put the binary rename in for now in a future proof way but I'm guessing you'd all rather merge a simplified PR and wait, hence I pushed the simplifications.

Whatever happens I've learnt a lot and appreciate the fast and really helpful contributions. Everything is re-tested, the commit is squashed, nix path-info looks good. Hopefully I haven't missed  anything and this is good now.

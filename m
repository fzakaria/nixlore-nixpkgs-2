From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs*: normalise names to better fit other packages
Date: Tue, 25 Apr 2023 12:41:53 +0000
Message-ID: <199835.c1521723688@nixpkgs.nixlore.dev>
In-Reply-To: <199835@nixpkgs.nixlore.dev>
References: <199835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199835#issuecomment-1521723688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This creates a commit where you cannot bisect on because there a many evaluations errors.

Then flip the order around: An initial commit to introduce the aliases in `all-packages.nix`, another commit to do the treewide change, and another to move the aliases to `aliases.nix`. Generally there's always a decent way to order commits, please consider doing this in the future to make reviews easier.

And also generally, if you get feedback to a PR, at least wait until the feedback is resolved if you're gonna merge it yourself. But even better, don't merge your own PR's, only do that in justified situations.

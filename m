From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Thu, 23 Feb 2023 16:40:35 +0000
Message-ID: <216771.c1442090640@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1442090640
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's hopefully pretty rare that you _need_ master to make a PR. Usually nixos-unstable or `git merge-base origin/master origin/staging` (which is nice because then you can change the PR base without all hell breaking loose) is enough. Are you often finding that you want to make or fix merge conflicts in node-related PRs that need a more recent commit than unstable?

It is not often, no, but has occured (and I've experienced it with other "big" packages that get merged directly to `master` and aren't leaves in the dependency tree). It's not the biggest bother for me personally, but I do notice people in Matrix and Discord and such end up rebuilding Node.js to test their PR so I brought it up

Also nixpkgs-review defaults to building from `master` so I do have to manually get it to retarget against another branch sometimes because of that (but obviously that can also be worked around)

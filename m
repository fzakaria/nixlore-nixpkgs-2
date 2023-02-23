From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Thu, 23 Feb 2023 16:34:58 +0000
Message-ID: <216771.c1442082745@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1442082745
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've known several people (including myself) to pull from `master` when preparing a PR or fixing merge conflicts, but end up having to wait an hour or two rebuilding Node.js if it went straight to `master` and Hydra hadn't built/cached it yet

It's hopefully pretty rare that you _need_ master to make a PR.  Usually nixos-unstable or `git merge-base origin/master origin/staging` (which is nice because then you can change the PR base without all hell breaking loose) is enough.  Are you often finding that you want to make or fix merge conflicts in node-related PRs that need a more recent commit than unstable?

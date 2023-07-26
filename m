From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.0b3 -> 3.12.0b4
Date: Wed, 26 Jul 2023 01:03:48 +0000
Message-ID: <243074.c1650810721@nixpkgs.nixlore.dev>
In-Reply-To: <243074@nixpkgs.nixlore.dev>
References: <243074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243074#issuecomment-1650810721
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243074-to-release-23.05 origin/release-23.05
cd .worktree/backport-243074-to-release-23.05
git checkout -b backport-243074-to-release-23.05
ancref=$(git merge-base 6fd9edc94426a3c050ad589c8f033b5ca55454c7 6245a65b022e0e42a8bedff8db8722a15a70a6d5)
git cherry-pick -x $ancref..6245a65b022e0e42a8bedff8db8722a15a70a6d5
```

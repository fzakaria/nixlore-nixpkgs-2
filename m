From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix homepages with permanent redirect to https
Date: Wed, 29 Dec 2021 15:27:33 +0000
Message-ID: <152591.c1002648687@nixpkgs.nixlore.dev>
In-Reply-To: <152591@nixpkgs.nixlore.dev>
References: <152591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152591#issuecomment-1002648687
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-152591-to-release-21.05 origin/release-21.05
cd .worktree/backport-152591-to-release-21.05
git checkout -b backport-152591-to-release-21.05
ancref=$(git merge-base 8927dd047c3c759051502701462ef68b718dfa62 39a0a70d290c8059b13c78e5bb01e3bdef968737)
git cherry-pick -x $ancref..39a0a70d290c8059b13c78e5bb01e3bdef968737
```

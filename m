From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 0.166.0 -> 0.166.2
Date: Wed, 02 Jun 2021 08:20:55 +0000
Message-ID: <125035.c852842838@nixpkgs.nixlore.dev>
In-Reply-To: <125035@nixpkgs.nixlore.dev>
References: <125035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125035#issuecomment-852842838
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125035-to-release-21.05 origin/release-21.05
cd .worktree/backport-125035-to-release-21.05
git checkout -b backport-125035-to-release-21.05
ancref=$(git merge-base f924460e91cba6473c5dc4b8ccb1a1cfc05bc2d7 5d64abee44f4b7b13e16ea910eadcb79c998c2e7)
git cherry-pick -x $ancref..5d64abee44f4b7b13e16ea910eadcb79c998c2e7
```

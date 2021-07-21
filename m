From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-07-20
Date: Wed, 21 Jul 2021 11:17:11 +0000
Message-ID: <130845.c884110742@nixpkgs.nixlore.dev>
In-Reply-To: <130845@nixpkgs.nixlore.dev>
References: <130845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130845#issuecomment-884110742
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130845-to-release-21.05 origin/release-21.05
cd .worktree/backport-130845-to-release-21.05
git checkout -b backport-130845-to-release-21.05
ancref=$(git merge-base 8472d44b82084f8b638b0dca248fae61b9bd1bad ac887a4abc6529cf7817539db2709107cfbad573)
git cherry-pick -x $ancref..ac887a4abc6529cf7817539db2709107cfbad573
```

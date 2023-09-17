From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 12.2.5 -> 12.3.0
Date: Sun, 17 Sep 2023 10:53:41 +0000
Message-ID: <253350.c1722450130@nixpkgs.nixlore.dev>
In-Reply-To: <253350@nixpkgs.nixlore.dev>
References: <253350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253350#issuecomment-1722450130
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253350-to-release-23.05 origin/release-23.05
cd .worktree/backport-253350-to-release-23.05
git checkout -b backport-253350-to-release-23.05
ancref=$(git merge-base c65cdcadc22d87ea858233fafb510237d3800609 63e43aaa9f8a1b370130495c3f4c2d1c8428b391)
git cherry-pick -x $ancref..63e43aaa9f8a1b370130495c3f4c2d1c8428b391
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.90 -> 3.91
Date: Sat, 01 Jul 2023 11:06:49 +0000
Message-ID: <240702.c1615851669@nixpkgs.nixlore.dev>
In-Reply-To: <240702@nixpkgs.nixlore.dev>
References: <240702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240702#issuecomment-1615851669
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240702-to-release-23.05 origin/release-23.05
cd .worktree/backport-240702-to-release-23.05
git checkout -b backport-240702-to-release-23.05
ancref=$(git merge-base d8ee9f63adaca07c9b94c96c1171b161c8115726 fa93045a5b843395f510e7739197badf9a42004e)
git cherry-pick -x $ancref..fa93045a5b843395f510e7739197badf9a42004e
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.9.1 -> 2.9.2
Date: Wed, 24 May 2023 09:03:48 +0000
Message-ID: <233728.c1560728320@nixpkgs.nixlore.dev>
In-Reply-To: <233728@nixpkgs.nixlore.dev>
References: <233728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233728#issuecomment-1560728320
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233728-to-release-22.11 origin/release-22.11
cd .worktree/backport-233728-to-release-22.11
git checkout -b backport-233728-to-release-22.11
ancref=$(git merge-base dfc509bc1b89020a52a61f322c5ee7909e927536 6c0ea0cabade7d13d19c55a44957b690136a4e33)
git cherry-pick -x $ancref..6c0ea0cabade7d13d19c55a44957b690136a4e33
```

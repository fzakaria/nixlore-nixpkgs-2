From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat2: 0.12.2 -> 0.12.3
Date: Sun, 30 Jan 2022 11:50:01 +0000
Message-ID: <155170.c1025126240@nixpkgs.nixlore.dev>
In-Reply-To: <155170@nixpkgs.nixlore.dev>
References: <155170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155170#issuecomment-1025126240
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155170-to-release-21.11 origin/release-21.11
cd .worktree/backport-155170-to-release-21.11
git checkout -b backport-155170-to-release-21.11
ancref=$(git merge-base ce6fd0d857b518f8794b37dd67ed4786af315609 98798ddb7fa5e0e6a233c1b6814a535308e6eceb)
git cherry-pick -x $ancref..98798ddb7fa5e0e6a233c1b6814a535308e6eceb
```

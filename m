From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: 0.11.0 -> 0.11.1
Date: Fri, 21 Jan 2022 05:04:00 +0000
Message-ID: <155919.c1018183420@nixpkgs.nixlore.dev>
In-Reply-To: <155919@nixpkgs.nixlore.dev>
References: <155919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155919#issuecomment-1018183420
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155919-to-release-21.11 origin/release-21.11
cd .worktree/backport-155919-to-release-21.11
git checkout -b backport-155919-to-release-21.11
ancref=$(git merge-base 8262062c575abd40ab7eb3dd9e1b4cb7a417bfc8 fdb290acbc01850ab124676f35d3d860b1b78982)
git cherry-pick -x $ancref..fdb290acbc01850ab124676f35d3d860b1b78982
```

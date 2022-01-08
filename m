From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elisp misc updates
Date: Sat, 08 Jan 2022 22:53:25 +0000
Message-ID: <154055.c1008171169@nixpkgs.nixlore.dev>
In-Reply-To: <154055@nixpkgs.nixlore.dev>
References: <154055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154055#issuecomment-1008171169
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-154055-to-release-21.11 origin/release-21.11
cd .worktree/backport-154055-to-release-21.11
git checkout -b backport-154055-to-release-21.11
ancref=$(git merge-base acae534d06565ee054916bfb3c747a188ba1f203 30b3b39f72e7c61844df3dc1fe793d7805aae646)
git cherry-pick -x $ancref..30b3b39f72e7c61844df3dc1fe793d7805aae646
```

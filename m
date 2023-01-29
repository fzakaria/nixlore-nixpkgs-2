From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add missing runtime dependencies
Date: Sun, 29 Jan 2023 18:19:55 +0000
Message-ID: <212846.c1407734542@nixpkgs.nixlore.dev>
In-Reply-To: <212846@nixpkgs.nixlore.dev>
References: <212846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212846#issuecomment-1407734542
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212846-to-release-22.11 origin/release-22.11
cd .worktree/backport-212846-to-release-22.11
git checkout -b backport-212846-to-release-22.11
ancref=$(git merge-base 88878eab124f4cc82cfc7fca73cf44a110e469fd ac636c9e22096040f1d111353512faf117990e7e)
git cherry-pick -x $ancref..ac636c9e22096040f1d111353512faf117990e7e
```

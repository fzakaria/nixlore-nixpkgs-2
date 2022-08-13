From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardlink: remove
Date: Sat, 13 Aug 2022 22:50:40 +0000
Message-ID: <186372.c1214241698@nixpkgs.nixlore.dev>
In-Reply-To: <186372@nixpkgs.nixlore.dev>
References: <186372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186372#issuecomment-1214241698
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186372-to-release-22.05 origin/release-22.05
cd .worktree/backport-186372-to-release-22.05
git checkout -b backport-186372-to-release-22.05
ancref=$(git merge-base 71d9ee04f44051acbca335b6c5f583902e329987 2e506b019ca0ba0ee43617aa5f65192d899917b1)
git cherry-pick -x $ancref..2e506b019ca0ba0ee43617aa5f65192d899917b1
```

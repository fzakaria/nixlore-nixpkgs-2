From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.8 -> 20.10.9
Date: Tue, 26 Oct 2021 19:58:54 +0000
Message-ID: <140520.c952273269@nixpkgs.nixlore.dev>
In-Reply-To: <140520@nixpkgs.nixlore.dev>
References: <140520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140520#issuecomment-952273269
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140520-to-release-21.05 origin/release-21.05
cd .worktree/backport-140520-to-release-21.05
git checkout -b backport-140520-to-release-21.05
ancref=$(git merge-base 25da0b3bbbeb703285a493c0773dcccf3d46009b 144058e16d94268b1be8849421cb68420f2a0996)
git cherry-pick -x $ancref..144058e16d94268b1be8849421cb68420f2a0996
```

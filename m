From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 2.11.0 -> 2.11.1
Date: Sat, 09 Sep 2023 19:23:43 +0000
Message-ID: <254000.c1712583562@nixpkgs.nixlore.dev>
In-Reply-To: <254000@nixpkgs.nixlore.dev>
References: <254000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254000#issuecomment-1712583562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254000-to-release-23.05 origin/release-23.05
cd .worktree/backport-254000-to-release-23.05
git checkout -b backport-254000-to-release-23.05
ancref=$(git merge-base 059ee99ef4451a3663329daa596e6586191f2528 652837d9d4c876322a80d79961cd88f046fea162)
git cherry-pick -x $ancref..652837d9d4c876322a80d79961cd88f046fea162
```

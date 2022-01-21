From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernels 2022-01-20
Date: Fri, 21 Jan 2022 00:53:42 +0000
Message-ID: <155929.c1018060612@nixpkgs.nixlore.dev>
In-Reply-To: <155929@nixpkgs.nixlore.dev>
References: <155929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155929#issuecomment-1018060612
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155929-to-release-21.11 origin/release-21.11
cd .worktree/backport-155929-to-release-21.11
git checkout -b backport-155929-to-release-21.11
ancref=$(git merge-base fde7c9d409cf012d53d065364532793c93191dcb 89cc4c1ee66927cf1a4ed84184884be672450e38)
git cherry-pick -x $ancref..89cc4c1ee66927cf1a4ed84184884be672450e38
```

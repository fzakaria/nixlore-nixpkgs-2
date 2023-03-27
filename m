From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.8.4 -> 15.9.3
Date: Mon, 27 Mar 2023 09:04:49 +0000
Message-ID: <220482.c1484774165@nixpkgs.nixlore.dev>
In-Reply-To: <220482@nixpkgs.nixlore.dev>
References: <220482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220482#issuecomment-1484774165
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220482-to-release-22.11 origin/release-22.11
cd .worktree/backport-220482-to-release-22.11
git checkout -b backport-220482-to-release-22.11
ancref=$(git merge-base 2892a0fdc9f6312840ca26611fd28d8974cc826a 54b1691f169347e2d9342d3a7ca0a32ffdab39e0)
git cherry-pick -x $ancref..54b1691f169347e2d9342d3a7ca0a32ffdab39e0
```

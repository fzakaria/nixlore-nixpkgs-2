From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki,promtail: 2.8.3 -> 2.8.4
Date: Mon, 14 Aug 2023 10:45:01 +0000
Message-ID: <248715.c1677094414@nixpkgs.nixlore.dev>
In-Reply-To: <248715@nixpkgs.nixlore.dev>
References: <248715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248715#issuecomment-1677094414
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248715-to-release-23.05 origin/release-23.05
cd .worktree/backport-248715-to-release-23.05
git checkout -b backport-248715-to-release-23.05
ancref=$(git merge-base 2ec41485ae1ca765333e753deddb1453c2ba21fa 0660ea28dae1b67d9203630ac82c7e1c51b33e7e)
git cherry-pick -x $ancref..0660ea28dae1b67d9203630ac82c7e1c51b33e7e
```

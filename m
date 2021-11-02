From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.6.2 -> 2.6.3
Date: Tue, 02 Nov 2021 20:00:25 +0000
Message-ID: <144275.c958122997@nixpkgs.nixlore.dev>
In-Reply-To: <144275@nixpkgs.nixlore.dev>
References: <144275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144275#issuecomment-958122997
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144275-to-release-21.05 origin/release-21.05
cd .worktree/backport-144275-to-release-21.05
git checkout -b backport-144275-to-release-21.05
ancref=$(git merge-base 1cb23458456d395e41de07c084509624ec4886fd 4d2c01891ffd87782fdf4f2f46b163d44df5ac3a)
git cherry-pick -x $ancref..4d2c01891ffd87782fdf4f2f46b163d44df5ac3a
```

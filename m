From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: 1.13.0 -> 1.13.1
Date: Wed, 14 Jun 2023 01:25:04 +0000
Message-ID: <237605.c1590294974@nixpkgs.nixlore.dev>
In-Reply-To: <237605@nixpkgs.nixlore.dev>
References: <237605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237605#issuecomment-1590294974
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237605-to-release-23.05 origin/release-23.05
cd .worktree/backport-237605-to-release-23.05
git checkout -b backport-237605-to-release-23.05
ancref=$(git merge-base 7907dd9d6b7d3aa95b1ab1c3037ca00a72e69658 8879a43f7a0a95aa00b0b54dfce68ffc7d68aa3c)
git cherry-pick -x $ancref..8879a43f7a0a95aa00b0b54dfce68ffc7d68aa3c
```

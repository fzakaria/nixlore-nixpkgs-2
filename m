From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.163 -> 0.0.166
Date: Mon, 21 Aug 2023 19:05:24 +0000
Message-ID: <250579.c1686874404@nixpkgs.nixlore.dev>
In-Reply-To: <250579@nixpkgs.nixlore.dev>
References: <250579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250579#issuecomment-1686874404
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250579-to-release-23.05 origin/release-23.05
cd .worktree/backport-250579-to-release-23.05
git checkout -b backport-250579-to-release-23.05
ancref=$(git merge-base c60346f790170f58d67773157bdc80698900cc2c f86455d9a489d962646871a78c5f0ea399a87a37)
git cherry-pick -x $ancref..f86455d9a489d962646871a78c5f0ea399a87a37
```

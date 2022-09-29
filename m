From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.0.0244 -> 9.0.0609
Date: Thu, 29 Sep 2022 14:57:13 +0000
Message-ID: <193210.c1262404292@nixpkgs.nixlore.dev>
In-Reply-To: <193210@nixpkgs.nixlore.dev>
References: <193210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193210#issuecomment-1262404292
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193210-to-release-22.05 origin/release-22.05
cd .worktree/backport-193210-to-release-22.05
git checkout -b backport-193210-to-release-22.05
ancref=$(git merge-base 4dd035239719fc7992a4214934ecaf2a943d5ec0 ec17998f1b63db6e7b21a0eee9ed7b8b862c70d9)
git cherry-pick -x $ancref..ec17998f1b63db6e7b21a0eee9ed7b8b862c70d9
```

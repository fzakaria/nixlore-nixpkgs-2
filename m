From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtthost: 0.20.0 -> 0.21.0
Date: Sat, 07 Oct 2023 05:01:45 +0000
Message-ID: <259396.c1751601843@nixpkgs.nixlore.dev>
In-Reply-To: <259396@nixpkgs.nixlore.dev>
References: <259396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259396#issuecomment-1751601843
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-259396-to-release-23.05 origin/release-23.05
cd .worktree/backport-259396-to-release-23.05
git checkout -b backport-259396-to-release-23.05
ancref=$(git merge-base 944e26dc6098cfbdbbc86af7cef4bd66b1786c73 7de62195d763b917964e7e79671efcf7eb5b5543)
git cherry-pick -x $ancref..7de62195d763b917964e7e79671efcf7eb5b5543
```

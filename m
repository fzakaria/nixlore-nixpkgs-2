From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Android Studio updates
Date: Tue, 14 Dec 2021 23:05:59 +0000
Message-ID: <150723.c994123204@nixpkgs.nixlore.dev>
In-Reply-To: <150723@nixpkgs.nixlore.dev>
References: <150723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150723#issuecomment-994123204
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150723-to-release-21.11 origin/release-21.11
cd .worktree/backport-150723-to-release-21.11
git checkout -b backport-150723-to-release-21.11
ancref=$(git merge-base db2588598caa0f1f96f188b1223a449519a6c1d8 71ecd11a16123dd9fa46e9359962f102afdb286b)
git cherry-pick -x $ancref..71ecd11a16123dd9fa46e9359962f102afdb286b
```

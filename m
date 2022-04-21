From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigi: 3.0.3 -> 3.2.1
Date: Thu, 21 Apr 2022 15:05:02 +0000
Message-ID: <166389.c1105347231@nixpkgs.nixlore.dev>
In-Reply-To: <166389@nixpkgs.nixlore.dev>
References: <166389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166389#issuecomment-1105347231
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166389-to-release-21.11 origin/release-21.11
cd .worktree/backport-166389-to-release-21.11
git checkout -b backport-166389-to-release-21.11
ancref=$(git merge-base bae4151167abafb48fd9a2adf22efecbab23d81a 719761bb77ec3dab163c80be55c41baad1e4a246)
git cherry-pick -x $ancref..719761bb77ec3dab163c80be55c41baad1e4a246
```

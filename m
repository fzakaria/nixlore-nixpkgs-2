From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: 1.20.0.0 -> 1.31.0.0
Date: Fri, 31 Mar 2023 10:16:01 +0000
Message-ID: <220589.c1491683922@nixpkgs.nixlore.dev>
In-Reply-To: <220589@nixpkgs.nixlore.dev>
References: <220589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220589#issuecomment-1491683922
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220589-to-release-22.11 origin/release-22.11
cd .worktree/backport-220589-to-release-22.11
git checkout -b backport-220589-to-release-22.11
ancref=$(git merge-base 2ce9b9842b5e63884dfc3dea6689769e2a1ea309 fe5c43391ecc031770f0bdda2fcbaf0c52cb741f)
git cherry-pick -x $ancref..fe5c43391ecc031770f0bdda2fcbaf0c52cb741f
```

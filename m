From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages_new.sbclPackages.cl-freeimage: fix build
Date: Sat, 11 Feb 2023 14:09:50 +0000
Message-ID: <215811.c1426779182@nixpkgs.nixlore.dev>
In-Reply-To: <215811@nixpkgs.nixlore.dev>
References: <215811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215811#issuecomment-1426779182
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215811-to-release-22.11 origin/release-22.11
cd .worktree/backport-215811-to-release-22.11
git checkout -b backport-215811-to-release-22.11
ancref=$(git merge-base 782caacdc9434a41e8736946945c92357073d8a3 ee43b5814287b3641ce1d041a7cd59c1c5e8a631)
git cherry-pick -x $ancref..ee43b5814287b3641ce1d041a7cd59c1c5e8a631
```

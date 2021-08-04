From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Wed, 04 Aug 2021 20:00:32 +0000
Message-ID: <126980.c892934978@nixpkgs.nixlore.dev>
In-Reply-To: <126980@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#issuecomment-892934978
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-126980-to-release-21.05 origin/release-21.05
cd .worktree/backport-126980-to-release-21.05
git checkout -b backport-126980-to-release-21.05
ancref=$(git merge-base e8a41956a7a1ffed308d497f456d25bb2d3a5dbe fd7dcd2cf4ada16d40a39856204fc2b8f16a4aed)
git cherry-pick -x $ancref..fd7dcd2cf4ada16d40a39856204fc2b8f16a4aed
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update android studio previews
Date: Fri, 04 Feb 2022 14:40:53 +0000
Message-ID: <157856.c1030049449@nixpkgs.nixlore.dev>
In-Reply-To: <157856@nixpkgs.nixlore.dev>
References: <157856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157856#issuecomment-1030049449
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157856-to-release-21.11 origin/release-21.11
cd .worktree/backport-157856-to-release-21.11
git checkout -b backport-157856-to-release-21.11
ancref=$(git merge-base b43e0ae859c18e3b54766f79dff58736dbb6ac00 b9fa206fe30a4dfe12e7567f32ce30007f7b04b8)
git cherry-pick -x $ancref..b9fa206fe30a4dfe12e7567f32ce30007f7b04b8
```

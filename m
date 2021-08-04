From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 2.12.2 -> 2.16.1 fixes #132394
Date: Wed, 04 Aug 2021 23:40:25 +0000
Message-ID: <132459.c893046602@nixpkgs.nixlore.dev>
In-Reply-To: <132459@nixpkgs.nixlore.dev>
References: <132459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132459#issuecomment-893046602
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132459-to-release-21.05 origin/release-21.05
cd .worktree/backport-132459-to-release-21.05
git checkout -b backport-132459-to-release-21.05
ancref=$(git merge-base 16851a19a606858091cad14a6461c23be395d5e3 8508cada6d4c293057dd3780569e00cd741ad730)
git cherry-pick -x $ancref..8508cada6d4c293057dd3780569e00cd741ad730
```

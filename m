From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 0.9.2b -> 0.9.3
Date: Wed, 09 Jun 2021 11:34:08 +0000
Message-ID: <126215.c857619216@nixpkgs.nixlore.dev>
In-Reply-To: <126215@nixpkgs.nixlore.dev>
References: <126215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126215#issuecomment-857619216
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-126215-to-release-21.05 origin/release-21.05
cd .worktree/backport-126215-to-release-21.05
git checkout -b backport-126215-to-release-21.05
ancref=$(git merge-base ea4e8724f88281d319421918c743cfb54a550002 9306fb9f3d8ecc0ad94fb36775f6155a35a71b92)
git cherry-pick -x $ancref..9306fb9f3d8ecc0ad94fb36775f6155a35a71b92
```

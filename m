From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_15: 1.15.13 -> 1.15.14, go_1_16: 1.16.5 -> 1.16.6
Date: Wed, 14 Jul 2021 03:06:09 +0000
Message-ID: <130111.c879549283@nixpkgs.nixlore.dev>
In-Reply-To: <130111@nixpkgs.nixlore.dev>
References: <130111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130111#issuecomment-879549283
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130111-to-release-21.05 origin/release-21.05
cd .worktree/backport-130111-to-release-21.05
git checkout -b backport-130111-to-release-21.05
ancref=$(git merge-base 7716a2ea37e322c20e9693f8adb7122ddd1aeea9 4695639fdef6095c3b4358d55f5947235159d7e8)
git cherry-pick -x $ancref..4695639fdef6095c3b4358d55f5947235159d7e8
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20230613 -> 20230808
Date: Tue, 08 Aug 2023 23:53:24 +0000
Message-ID: <247980.c1670459790@nixpkgs.nixlore.dev>
In-Reply-To: <247980@nixpkgs.nixlore.dev>
References: <247980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247980#issuecomment-1670459790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247980-to-release-23.05 origin/release-23.05
cd .worktree/backport-247980-to-release-23.05
git checkout -b backport-247980-to-release-23.05
ancref=$(git merge-base c9a4aa0cd93d9c73a50015d9df19ee65e5f793f8 9454516b8ce9854db6b53809636db490b1f3ce5f)
git cherry-pick -x $ancref..9454516b8ce9854db6b53809636db490b1f3ce5f
```

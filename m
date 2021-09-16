From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.60.0 -> 1.60.1
Date: Thu, 16 Sep 2021 06:37:47 +0000
Message-ID: <138003.c920619795@nixpkgs.nixlore.dev>
In-Reply-To: <138003@nixpkgs.nixlore.dev>
References: <138003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138003#issuecomment-920619795
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138003-to-release-21.05 origin/release-21.05
cd .worktree/backport-138003-to-release-21.05
git checkout -b backport-138003-to-release-21.05
ancref=$(git merge-base 7ac53ad7b954c1b349d4172c38767e8e77ac4640 6ddc49fac23d751094405a45db810daf2f65a5bf)
git cherry-pick -x $ancref..6ddc49fac23d751094405a45db810daf2f65a5bf
```

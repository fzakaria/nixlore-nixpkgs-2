From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: 2.7.4 -> 2.7.5
Date: Sat, 05 Aug 2023 19:05:07 +0000
Message-ID: <247015.c1666582470@nixpkgs.nixlore.dev>
In-Reply-To: <247015@nixpkgs.nixlore.dev>
References: <247015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247015#issuecomment-1666582470
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247015-to-release-23.05 origin/release-23.05
cd .worktree/backport-247015-to-release-23.05
git checkout -b backport-247015-to-release-23.05
ancref=$(git merge-base 84c3cd84614b280de94ebc27c5c71829e887faaa ff2026987f5e57ddfb6e449f88abc901c939789a)
git cherry-pick -x $ancref..ff2026987f5e57ddfb6e449f88abc901c939789a
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 6.0.11 -> 6.0.12
Date: Fri, 09 Dec 2022 16:03:19 +0000
Message-ID: <205293.c1344481698@nixpkgs.nixlore.dev>
In-Reply-To: <205293@nixpkgs.nixlore.dev>
References: <205293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205293#issuecomment-1344481698
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205293-to-release-22.11 origin/release-22.11
cd .worktree/backport-205293-to-release-22.11
git checkout -b backport-205293-to-release-22.11
ancref=$(git merge-base aaac4123e3e33e779af54361a244857d029a64dd 0a4ede984ccc2daee0e59746145b15442b444925)
git cherry-pick -x $ancref..0a4ede984ccc2daee0e59746145b15442b444925
```

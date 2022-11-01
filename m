From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Tue, 01 Nov 2022 19:35:39 +0000
Message-ID: <198068.c1299016520@nixpkgs.nixlore.dev>
In-Reply-To: <198068@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#issuecomment-1299016520
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198068-to-release-22.05 origin/release-22.05
cd .worktree/backport-198068-to-release-22.05
git checkout -b backport-198068-to-release-22.05
ancref=$(git merge-base 93a2ebf4cdf544d4e9ab7697f9fcd4e9410ba9b9 c765c2d079a1c305df167ecda4d9e67255d87bc1)
git cherry-pick -x $ancref..c765c2d079a1c305df167ecda4d9e67255d87bc1
```

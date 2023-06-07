From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticker: 4.5.13 -> 4.5.14
Date: Wed, 07 Jun 2023 13:58:42 +0000
Message-ID: <236402.c1580883127@nixpkgs.nixlore.dev>
In-Reply-To: <236402@nixpkgs.nixlore.dev>
References: <236402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236402#issuecomment-1580883127
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236402-to-release-23.05 origin/release-23.05
cd .worktree/backport-236402-to-release-23.05
git checkout -b backport-236402-to-release-23.05
ancref=$(git merge-base fe2fb24a00ec510d29ccd4e36af72a0c55d81ec0 d7d3dd6bf7dcf7f97a1f80fb913e4bb9621efb80)
git cherry-pick -x $ancref..d7d3dd6bf7dcf7f97a1f80fb913e4bb9621efb80
```

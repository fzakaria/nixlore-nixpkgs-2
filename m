From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Sat, 09 Sep 2023 04:27:35 +0000
Message-ID: <253939.c1712410914@nixpkgs.nixlore.dev>
In-Reply-To: <253939@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#issuecomment-1712410914
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253939-to-release-23.05 origin/release-23.05
cd .worktree/backport-253939-to-release-23.05
git checkout -b backport-253939-to-release-23.05
ancref=$(git merge-base 6b7d60a6876dceafd57d3ae18b827fe9fc1835d3 1e0561d78a3d3cd84bac45ab474af82e32802120)
git cherry-pick -x $ancref..1e0561d78a3d3cd84bac45ab474af82e32802120
```

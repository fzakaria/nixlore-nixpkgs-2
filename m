From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Sat, 08 Jul 2023 12:26:58 +0000
Message-ID: <240419.c1627213946@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1627213946
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240419-to-release-23.05 origin/release-23.05
cd .worktree/backport-240419-to-release-23.05
git checkout -b backport-240419-to-release-23.05
ancref=$(git merge-base aecd4e5de22dedd36c7d1544affe1e4d92d9610c fb9252fa480ed385afd54df611c747aac008a9cf)
git cherry-pick -x $ancref..fb9252fa480ed385afd54df611c747aac008a9cf
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 9.5.0 -> 9.6.0
Date: Wed, 16 Aug 2023 16:38:00 +0000
Message-ID: <249421.c1680933212@nixpkgs.nixlore.dev>
In-Reply-To: <249421@nixpkgs.nixlore.dev>
References: <249421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249421#issuecomment-1680933212
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249421-to-release-23.05 origin/release-23.05
cd .worktree/backport-249421-to-release-23.05
git checkout -b backport-249421-to-release-23.05
ancref=$(git merge-base 8737f92137c6339c543ed3300eb684add03e5f7e 3f2a40e34df69b2e5a17edff820f692b07523677)
git cherry-pick -x $ancref..3f2a40e34df69b2e5a17edff820f692b07523677
```

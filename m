From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: cast baseImageFreeSpace to str
Date: Sun, 01 Aug 2021 19:19:34 +0000
Message-ID: <132345.c890572397@nixpkgs.nixlore.dev>
In-Reply-To: <132345@nixpkgs.nixlore.dev>
References: <132345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132345#issuecomment-890572397
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132345-to-release-21.05 origin/release-21.05
cd .worktree/backport-132345-to-release-21.05
git checkout -b backport-132345-to-release-21.05
ancref=$(git merge-base 29c76b8c02676fba7a65c5f1228db8e727f33617 b5fab53628e8f080bae24ea1396f72d9d21e1f9b)
git cherry-pick -x $ancref..b5fab53628e8f080bae24ea1396f72d9d21e1f9b
```

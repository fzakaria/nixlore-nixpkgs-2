From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: link to all nix versions
Date: Sun, 29 May 2022 19:35:31 +0000
Message-ID: <175138.c1140510953@nixpkgs.nixlore.dev>
In-Reply-To: <175138@nixpkgs.nixlore.dev>
References: <175138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175138#issuecomment-1140510953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175138-to-release-22.05 origin/release-22.05
cd .worktree/backport-175138-to-release-22.05
git checkout -b backport-175138-to-release-22.05
ancref=$(git merge-base 08a7dbcf88689ddfb7bc3bc232cbe080e9ef696a b8f31e9e3b9611759495646a6f082d91bb136ae8)
git cherry-pick -x $ancref..b8f31e9e3b9611759495646a6f082d91bb136ae8
```

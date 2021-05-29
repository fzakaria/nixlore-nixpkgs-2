From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: fix build on darwin
Date: Sat, 29 May 2021 17:36:43 +0000
Message-ID: <124337.c850870363@nixpkgs.nixlore.dev>
In-Reply-To: <124337@nixpkgs.nixlore.dev>
References: <124337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124337#issuecomment-850870363
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124337-to-release-21.05 origin/release-21.05
cd .worktree/backport-124337-to-release-21.05
git checkout -b backport-124337-to-release-21.05
ancref=$(git merge-base 501e54080dfc82c41011d371677a7390eab61586 bf9b83075f320cf401eda7a7968ddeaea47fb37f)
git cherry-pick -x $ancref..bf9b83075f320cf401eda7a7968ddeaea47fb37f
```

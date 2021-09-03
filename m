From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Fix gitaly-git2go binary name
Date: Fri, 03 Sep 2021 11:26:50 +0000
Message-ID: <136569.c912466651@nixpkgs.nixlore.dev>
In-Reply-To: <136569@nixpkgs.nixlore.dev>
References: <136569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136569#issuecomment-912466651
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136569-to-release-21.05 origin/release-21.05
cd .worktree/backport-136569-to-release-21.05
git checkout -b backport-136569-to-release-21.05
ancref=$(git merge-base b891957a976e4118322b36ab9e312e79925ec5d8 3b102b2731ef9615be237b6908d7541e428bd00e)
git cherry-pick -x $ancref..3b102b2731ef9615be237b6908d7541e428bd00e
```

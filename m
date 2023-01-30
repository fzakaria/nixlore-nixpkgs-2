From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.22.14 -> 3.22.15
Date: Mon, 30 Jan 2023 21:54:57 +0000
Message-ID: <213606.c1409410754@nixpkgs.nixlore.dev>
In-Reply-To: <213606@nixpkgs.nixlore.dev>
References: <213606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213606#issuecomment-1409410754
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-213606-to-release-22.11 origin/release-22.11
cd .worktree/backport-213606-to-release-22.11
git checkout -b backport-213606-to-release-22.11
ancref=$(git merge-base d88425e91ca77d6041fd0c1801012bcbe0fae56b 92929e2cfeb4326f2765b40c00bc1e913d1199a8)
git cherry-pick -x $ancref..92929e2cfeb4326f2765b40c00bc1e913d1199a8
```

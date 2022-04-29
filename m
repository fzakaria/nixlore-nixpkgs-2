From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb3: 3.2.1 -> 3.2.2
Date: Fri, 29 Apr 2022 19:45:25 +0000
Message-ID: <170393.c1113663353@nixpkgs.nixlore.dev>
In-Reply-To: <170393@nixpkgs.nixlore.dev>
References: <170393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170393#issuecomment-1113663353
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-170393-to-release-21.11 origin/release-21.11
cd .worktree/backport-170393-to-release-21.11
git checkout -b backport-170393-to-release-21.11
ancref=$(git merge-base cef05334ef64fa0e544d3af8c645b3c8c290ee2a 14fca0ca6ff878cb3c071fe5c233b5fd5ad8d13b)
git cherry-pick -x $ancref..14fca0ca6ff878cb3c071fe5c233b5fd5ad8d13b
```

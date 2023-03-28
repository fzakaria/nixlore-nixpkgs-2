From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.11.1 -> 3.11.2
Date: Tue, 28 Mar 2023 22:42:00 +0000
Message-ID: <222175.c1487697936@nixpkgs.nixlore.dev>
In-Reply-To: <222175@nixpkgs.nixlore.dev>
References: <222175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222175#issuecomment-1487697936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222175-to-release-22.11 origin/release-22.11
cd .worktree/backport-222175-to-release-22.11
git checkout -b backport-222175-to-release-22.11
ancref=$(git merge-base c4d958442734f9a33eacb6a06e4e656b88203d46 6480e5cd8d74725ab8b1af39ed975e118a42f8c9)
git cherry-pick -x $ancref..6480e5cd8d74725ab8b1af39ed975e118a42f8c9
```

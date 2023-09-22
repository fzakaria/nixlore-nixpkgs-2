From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zabbix: 6.0.14 -> 6.0.21, zabbix50: 5.0.33 -> 5.0.37, zabbix40: 4.0.44 -> 4.0.48
Date: Fri, 22 Sep 2023 20:27:59 +0000
Message-ID: <252963.c1731997553@nixpkgs.nixlore.dev>
In-Reply-To: <252963@nixpkgs.nixlore.dev>
References: <252963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252963#issuecomment-1731997553
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252963-to-release-23.05 origin/release-23.05
cd .worktree/backport-252963-to-release-23.05
git checkout -b backport-252963-to-release-23.05
ancref=$(git merge-base b1508f6cd1377714af3d7bd97cf6216f2870b53d 794923fa9b3468a74f4f93eb61186ace4c9ba92f)
git cherry-pick -x $ancref..794923fa9b3468a74f4f93eb61186ace4c9ba92f
```

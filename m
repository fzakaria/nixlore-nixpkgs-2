From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bravado-core: disable failing tests
Date: Tue, 07 Jun 2022 10:08:57 +0000
Message-ID: <174952.c1148467402@nixpkgs.nixlore.dev>
In-Reply-To: <174952@nixpkgs.nixlore.dev>
References: <174952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174952#issuecomment-1148467402
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-174952-to-release-22.05 origin/release-22.05
cd .worktree/backport-174952-to-release-22.05
git checkout -b backport-174952-to-release-22.05
ancref=$(git merge-base 033bd4fa9a8fbe0c68a88e925d9a884161044b25 5b9de4e2bba96d26dcd23071ed33a17f47ddc1ff)
git cherry-pick -x $ancref..5b9de4e2bba96d26dcd23071ed33a17f47ddc1ff
```

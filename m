From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: 0.13.1 -> 0.13.2
Date: Tue, 06 Jun 2023 17:57:51 +0000
Message-ID: <236264.c1579219687@nixpkgs.nixlore.dev>
In-Reply-To: <236264@nixpkgs.nixlore.dev>
References: <236264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236264#issuecomment-1579219687
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236264-to-release-23.05 origin/release-23.05
cd .worktree/backport-236264-to-release-23.05
git checkout -b backport-236264-to-release-23.05
ancref=$(git merge-base 81526f76d7bd14cd3f9c95bbefaffe78d9257042 47d1a74603aa23283fc205c63059f7fc32714755)
git cherry-pick -x $ancref..47d1a74603aa23283fc205c63059f7fc32714755
```

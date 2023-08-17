From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 115.0.5790.170 -> 116.0.5845.96
Date: Thu, 17 Aug 2023 20:43:58 +0000
Message-ID: <249703.c1682951073@nixpkgs.nixlore.dev>
In-Reply-To: <249703@nixpkgs.nixlore.dev>
References: <249703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249703#issuecomment-1682951073
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249703-to-release-23.05 origin/release-23.05
cd .worktree/backport-249703-to-release-23.05
git checkout -b backport-249703-to-release-23.05
ancref=$(git merge-base 3e3d385b299b284ba511eb1862395b4d40cd924e aea1ac02dbf8c1325364ae6ca8107e76af20cebb)
git cherry-pick -x $ancref..aea1ac02dbf8c1325364ae6ca8107e76af20cebb
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce: move legacy aliases outside the scope of xfce
Date: Sat, 28 May 2022 11:21:23 +0000
Message-ID: <174931.c1140241655@nixpkgs.nixlore.dev>
In-Reply-To: <174931@nixpkgs.nixlore.dev>
References: <174931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174931#issuecomment-1140241655
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-174931-to-release-22.05 origin/release-22.05
cd .worktree/backport-174931-to-release-22.05
git checkout -b backport-174931-to-release-22.05
ancref=$(git merge-base 18e4c7d8d12b2e43a9b4294af212f49d87d2c35b 52beb63f4ea7297b5945337c0442a96c35abd86f)
git cherry-pick -x $ancref..52beb63f4ea7297b5945337c0442a96c35abd86f
```

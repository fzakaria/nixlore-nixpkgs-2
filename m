From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.21.2 -> 1.21.3
Date: Sat, 17 Jul 2021 13:36:57 +0000
Message-ID: <130405.c881900543@nixpkgs.nixlore.dev>
In-Reply-To: <130405@nixpkgs.nixlore.dev>
References: <130405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130405#issuecomment-881900543
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130405-to-release-21.05 origin/release-21.05
cd .worktree/backport-130405-to-release-21.05
git checkout -b backport-130405-to-release-21.05
ancref=$(git merge-base eb7b4bafc5ccbdfae02d733afcabafc874179d90 175ead9a24db2c0c3d528faaf3e20d249b24df60)
git cherry-pick -x $ancref..175ead9a24db2c0c3d528faaf3e20d249b24df60
```

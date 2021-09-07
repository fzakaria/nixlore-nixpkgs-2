From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.28.106 -> 1.29.77
Date: Tue, 07 Sep 2021 02:51:57 +0000
Message-ID: <136830.c913951280@nixpkgs.nixlore.dev>
In-Reply-To: <136830@nixpkgs.nixlore.dev>
References: <136830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136830#issuecomment-913951280
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136830-to-release-21.05 origin/release-21.05
cd .worktree/backport-136830-to-release-21.05
git checkout -b backport-136830-to-release-21.05
ancref=$(git merge-base 87c6a8a7066117f547f05fcc678db4119059bbd9 0b31008a5205cf266a9d2efd0c1d7ea304d04d51)
git cherry-pick -x $ancref..0b31008a5205cf266a9d2efd0c1d7ea304d04d51
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 0.9.7 -> 0.9.8
Date: Sun, 12 Sep 2021 16:45:19 +0000
Message-ID: <136828.c917669880@nixpkgs.nixlore.dev>
In-Reply-To: <136828@nixpkgs.nixlore.dev>
References: <136828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136828#issuecomment-917669880
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136828-to-release-21.05 origin/release-21.05
cd .worktree/backport-136828-to-release-21.05
git checkout -b backport-136828-to-release-21.05
ancref=$(git merge-base 87c6a8a7066117f547f05fcc678db4119059bbd9 2194cab7049081c807027bcdb61f98ce5b7e9995)
git cherry-pick -x $ancref..2194cab7049081c807027bcdb61f98ce5b7e9995
```

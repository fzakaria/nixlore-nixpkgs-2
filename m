From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.855 -> 1.10.3.933
Date: Wed, 04 Aug 2021 14:46:49 +0000
Message-ID: <131960.c892720747@nixpkgs.nixlore.dev>
In-Reply-To: <131960@nixpkgs.nixlore.dev>
References: <131960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131960#issuecomment-892720747
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131960-to-release-21.05 origin/release-21.05
cd .worktree/backport-131960-to-release-21.05
git checkout -b backport-131960-to-release-21.05
ancref=$(git merge-base 4d4aa14a3e72c6a15895bc03f274be7f240d044a fea6b0e497fbda44ad1afd66286dde8e2151f0d7)
git cherry-pick -x $ancref..fea6b0e497fbda44ad1afd66286dde8e2151f0d7
```

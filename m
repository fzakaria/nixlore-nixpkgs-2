From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 92.0.4515.159 -> 93.0.4577.82
Date: Sun, 19 Sep 2021 19:52:41 +0000
Message-ID: <138520.c922527089@nixpkgs.nixlore.dev>
In-Reply-To: <138520@nixpkgs.nixlore.dev>
References: <138520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138520#issuecomment-922527089
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138520-to-release-21.05 origin/release-21.05
cd .worktree/backport-138520-to-release-21.05
git checkout -b backport-138520-to-release-21.05
ancref=$(git merge-base f21f2b07d785eb22530a5bc8b1adacb9ca91fea8 f8b837c808490644bc7de35108a2212c22c8b262)
git cherry-pick -x $ancref..f8b837c808490644bc7de35108a2212c22c8b262
```

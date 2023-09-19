From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 3.0.1 -> 3.0.2
Date: Tue, 19 Sep 2023 04:46:58 +0000
Message-ID: <254800.c1724825310@nixpkgs.nixlore.dev>
In-Reply-To: <254800@nixpkgs.nixlore.dev>
References: <254800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254800#issuecomment-1724825310
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254800-to-release-23.05 origin/release-23.05
cd .worktree/backport-254800-to-release-23.05
git checkout -b backport-254800-to-release-23.05
ancref=$(git merge-base 653ce4e45c2e9a15052ea67494345c549e060019 d8119659d4e4f57e5dd0c0be700354d10f64cb21)
git cherry-pick -x $ancref..d8119659d4e4f57e5dd0c0be700354d10f64cb21
```

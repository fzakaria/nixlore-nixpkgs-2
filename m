From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.79.2 -> 1.80.0
Date: Fri, 07 Jul 2023 13:53:53 +0000
Message-ID: <241961.c1625452280@nixpkgs.nixlore.dev>
In-Reply-To: <241961@nixpkgs.nixlore.dev>
References: <241961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241961#issuecomment-1625452280
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241961-to-release-23.05 origin/release-23.05
cd .worktree/backport-241961-to-release-23.05
git checkout -b backport-241961-to-release-23.05
ancref=$(git merge-base d9e8d5395ed0fd93ee23114e59ba5449992829a6 48c8e69ddacccd555d51dacef731e05a43598cd1)
git cherry-pick -x $ancref..48c8e69ddacccd555d51dacef731e05a43598cd1
```

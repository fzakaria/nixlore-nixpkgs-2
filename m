From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.15.8-zen1 -> 5.15.11-zen1
Date: Sat, 25 Dec 2021 17:53:13 +0000
Message-ID: <151733.c1001052157@nixpkgs.nixlore.dev>
In-Reply-To: <151733@nixpkgs.nixlore.dev>
References: <151733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151733#issuecomment-1001052157
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-151733-to-release-21.11 origin/release-21.11
cd .worktree/backport-151733-to-release-21.11
git checkout -b backport-151733-to-release-21.11
ancref=$(git merge-base a6dfbc523f45a8fd7fd71221e5b9f3206f0d1110 c5e9cacf97825203e97cc5a6070ba1fc1a465140)
git cherry-pick -x $ancref..c5e9cacf97825203e97cc5a6070ba1fc1a465140
```

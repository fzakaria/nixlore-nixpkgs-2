From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-alertmanager: fix homepage url and update script
Date: Tue, 07 Dec 2021 11:27:03 +0000
Message-ID: <149327.c987836224@nixpkgs.nixlore.dev>
In-Reply-To: <149327@nixpkgs.nixlore.dev>
References: <149327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149327#issuecomment-987836224
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-149327-to-release-21.11 origin/release-21.11
cd .worktree/backport-149327-to-release-21.11
git checkout -b backport-149327-to-release-21.11
ancref=$(git merge-base ebb7f07eec7dc57fc14acdc0b8206b4d4fe1da07 a7a662bf3dd0848d878415a5882b8aef9bb967d9)
git cherry-pick -x $ancref..a7a662bf3dd0848d878415a5882b8aef9bb967d9
```

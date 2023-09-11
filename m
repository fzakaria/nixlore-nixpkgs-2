From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312: 3.12.0b4 -> 3.12.0rc2; python38: 3.8.17 -> 3.7.18; python39: 3.9.17 -> 3.9.18
Date: Mon, 11 Sep 2023 14:47:55 +0000
Message-ID: <254221.c1714042218@nixpkgs.nixlore.dev>
In-Reply-To: <254221@nixpkgs.nixlore.dev>
References: <254221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254221#issuecomment-1714042218
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254221-to-release-23.05 origin/release-23.05
cd .worktree/backport-254221-to-release-23.05
git checkout -b backport-254221-to-release-23.05
ancref=$(git merge-base d3ccd5b6dd5f3602261b7de1f841bbf3fb6e9418 0a6f3b585712858a07a62c887f1d7179cdfe4e0c)
git cherry-pick -x $ancref..0a6f3b585712858a07a62c887f1d7179cdfe4e0c
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-mail: 5.0.1 -> 5.1.2
Date: Wed, 30 Nov 2022 04:47:11 +0000
Message-ID: <203430.c1331638879@nixpkgs.nixlore.dev>
In-Reply-To: <203430@nixpkgs.nixlore.dev>
References: <203430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203430#issuecomment-1331638879
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-203430-to-release-22.05 origin/release-22.05
cd .worktree/backport-203430-to-release-22.05
git checkout -b backport-203430-to-release-22.05
ancref=$(git merge-base d482492e139823459c381e54ef510ad092b0bee5 1a25877c44aa664ebba7c58a9d91c8873ef4f9d3)
git cherry-pick -x $ancref..1a25877c44aa664ebba7c58a9d91c8873ef4f9d3
```

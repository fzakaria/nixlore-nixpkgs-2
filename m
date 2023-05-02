From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux kernel updates 2023-04-30
Date: Tue, 02 May 2023 22:22:50 +0000
Message-ID: <229390.c1532231735@nixpkgs.nixlore.dev>
In-Reply-To: <229390@nixpkgs.nixlore.dev>
References: <229390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229390#issuecomment-1532231735
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-229390-to-release-22.11 origin/release-22.11
cd .worktree/backport-229390-to-release-22.11
git checkout -b backport-229390-to-release-22.11
ancref=$(git merge-base a48b1a1a7d3344ee565be2dbaa595f82685039de 30974ae135996ba882e0733a93c58d1ff05fd51d)
git cherry-pick -x $ancref..30974ae135996ba882e0733a93c58d1ff05fd51d
```

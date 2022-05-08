From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.38.109 -> 1.38.111
Date: Sun, 08 May 2022 05:43:10 +0000
Message-ID: <171472.c1120354713@nixpkgs.nixlore.dev>
In-Reply-To: <171472@nixpkgs.nixlore.dev>
References: <171472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171472#issuecomment-1120354713
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171472-to-release-21.11 origin/release-21.11
cd .worktree/backport-171472-to-release-21.11
git checkout -b backport-171472-to-release-21.11
ancref=$(git merge-base ccb9c0e53779ec8995d22b26cbc792ad13f8d503 e3f9f3a1b0d27301d97b1b4fb5a5d9157112da63)
git cherry-pick -x $ancref..e3f9f3a1b0d27301d97b1b4fb5a5d9157112da63
```

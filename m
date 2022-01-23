From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.2.3877 -> 8.2.4186
Date: Sun, 23 Jan 2022 22:40:54 +0000
Message-ID: <155587.c1019582538@nixpkgs.nixlore.dev>
In-Reply-To: <155587@nixpkgs.nixlore.dev>
References: <155587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155587#issuecomment-1019582538
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-155587-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-155587-to-staging-21.11
git checkout -b backport-155587-to-staging-21.11
ancref=$(git merge-base f681a690fb3b144c2a081e61682e09d8c4422fd9 ea5a1dd5e7c0afb3c14e1a27e3d2ebfaef9ff52b)
git cherry-pick -x $ancref..ea5a1dd5e7c0afb3c14e1a27e3d2ebfaef9ff52b
```

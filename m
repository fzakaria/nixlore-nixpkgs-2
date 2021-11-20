From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 9.6.23 -> 9.6.24, 10.18 -> 10.19, 11.13 -> 11.14, 12.8 -> 12.9, 13.4 -> 13.5, 14.0 -> 14.1
Date: Sat, 20 Nov 2021 21:52:22 +0000
Message-ID: <146464.c974716617@nixpkgs.nixlore.dev>
In-Reply-To: <146464@nixpkgs.nixlore.dev>
References: <146464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146464#issuecomment-974716617
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-146464-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-146464-to-staging-21.05
git checkout -b backport-146464-to-staging-21.05
ancref=$(git merge-base f57a2a6cf17fe3c5c80a603e01642a2b5a4c1393 85852b941d8e0888a98f1a21ac0a43875ccf7073)
git cherry-pick -x $ancref..85852b941d8e0888a98f1a21ac0a43875ccf7073
```

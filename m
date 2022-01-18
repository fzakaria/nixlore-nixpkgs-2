From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keycloak: Use LoadCredential to load secrets + module formatting
Date: Tue, 18 Jan 2022 21:52:20 +0000
Message-ID: <155367.c1015867482@nixpkgs.nixlore.dev>
In-Reply-To: <155367@nixpkgs.nixlore.dev>
References: <155367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155367#issuecomment-1015867482
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155367-to-release-21.11 origin/release-21.11
cd .worktree/backport-155367-to-release-21.11
git checkout -b backport-155367-to-release-21.11
ancref=$(git merge-base 262f5046c5c645f127ee75a78afdc722f6819a0c 95430e31f5af1e68540d2f1076a51bdcb9cd54bd)
git cherry-pick -x $ancref..95430e31f5af1e68540d2f1076a51bdcb9cd54bd
```

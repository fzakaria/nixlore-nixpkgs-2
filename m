From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: propagate openssl
Date: Tue, 06 Jun 2023 12:11:54 +0000
Message-ID: <236082.c1578647885@nixpkgs.nixlore.dev>
In-Reply-To: <236082@nixpkgs.nixlore.dev>
References: <236082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236082#issuecomment-1578647885
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-236082-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-236082-to-staging-23.05
git checkout -b backport-236082-to-staging-23.05
ancref=$(git merge-base 203f3a647117ba98838d5dfc439bda39ee3d7fb5 89ce4d8cac2502f60d5d82a8189a1feae250538c)
git cherry-pick -x $ancref..89ce4d8cac2502f60d5d82a8189a1feae250538c
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] llvmPackages_*.clang: stop passing LLVM_CONFIG_PATH unnecessarily
Date: Fri, 07 Jan 2022 14:07:11 +0000
Message-ID: <153340.c1007432880@nixpkgs.nixlore.dev>
In-Reply-To: <153340@nixpkgs.nixlore.dev>
References: <153340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153340#issuecomment-1007432880
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-153340-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-153340-to-staging-21.11
git checkout -b backport-153340-to-staging-21.11
ancref=$(git merge-base c6f7ec4c2a6b2910f53d083fd2a8d191d72758ac c58517aeed3ee840a0d92455e4f4231f2396d73f)
git cherry-pick -x $ancref..c58517aeed3ee840a0d92455e4f4231f2396d73f
```

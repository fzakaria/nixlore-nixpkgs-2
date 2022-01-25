From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.33-71 -> 2.33-78 (security)
Date: Tue, 25 Jan 2022 13:25:58 +0000
Message-ID: <156684.c1021180909@nixpkgs.nixlore.dev>
In-Reply-To: <156684@nixpkgs.nixlore.dev>
References: <156684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156684#issuecomment-1021180909
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-156684-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-156684-to-staging-21.11
git checkout -b backport-156684-to-staging-21.11
ancref=$(git merge-base f0c20873d3473c7395b8878a0af811837b538f77 13ab7d097f2e9b94e7c7544dde9bf29c0e19a7b2)
git cherry-pick -x $ancref..13ab7d097f2e9b94e7c7544dde9bf29c0e19a7b2
```

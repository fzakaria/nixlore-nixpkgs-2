From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: 3.0.17 -> 3.0.20
Date: Mon, 08 May 2023 11:46:06 +0000
Message-ID: <230565.c1538224870@nixpkgs.nixlore.dev>
In-Reply-To: <230565@nixpkgs.nixlore.dev>
References: <230565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230565#issuecomment-1538224870
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230565-to-release-22.11 origin/release-22.11
cd .worktree/backport-230565-to-release-22.11
git checkout -b backport-230565-to-release-22.11
ancref=$(git merge-base 494f8e2a53ce7d6b413070d7a1e1ef5f92114cb3 08b7d5bb2164ad54f5e2e05e820ed26858b0d4aa)
git cherry-pick -x $ancref..08b7d5bb2164ad54f5e2e05e820ed26858b0d4aa
```

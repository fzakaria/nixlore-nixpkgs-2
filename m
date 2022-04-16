From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.10.9 -> 1.10.10
Date: Sat, 16 Apr 2022 01:36:08 +0000
Message-ID: <168754.c1100501114@nixpkgs.nixlore.dev>
In-Reply-To: <168754@nixpkgs.nixlore.dev>
References: <168754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168754#issuecomment-1100501114
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-168754-to-release-21.11 origin/release-21.11
cd .worktree/backport-168754-to-release-21.11
git checkout -b backport-168754-to-release-21.11
ancref=$(git merge-base c18683f350c7b995d12ee4aa0003311d46a5ea93 c30945a93fbd3122a55ee6a63c9bfef7556bc82e)
git cherry-pick -x $ancref..c30945a93fbd3122a55ee6a63c9bfef7556bc82e
```

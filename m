From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.0.1 -> 1.1
Date: Sun, 18 Dec 2022 10:09:02 +0000
Message-ID: <206684.c1356764001@nixpkgs.nixlore.dev>
In-Reply-To: <206684@nixpkgs.nixlore.dev>
References: <206684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206684#issuecomment-1356764001
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-206684-to-release-22.05 origin/release-22.05
cd .worktree/backport-206684-to-release-22.05
git checkout -b backport-206684-to-release-22.05
ancref=$(git merge-base 95407e7c09787d8905a12f7072666d579877bd94 6c3fbca325f6d24504c2c1d5511a3e874617c59c)
git cherry-pick -x $ancref..6c3fbca325f6d24504c2c1d5511a3e874617c59c
```

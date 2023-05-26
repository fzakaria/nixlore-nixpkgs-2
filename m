From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernel updates for 2023-05-25
Date: Fri, 26 May 2023 09:07:17 +0000
Message-ID: <233927.c1564066523@nixpkgs.nixlore.dev>
In-Reply-To: <233927@nixpkgs.nixlore.dev>
References: <233927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233927#issuecomment-1564066523
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233927-to-release-22.11 origin/release-22.11
cd .worktree/backport-233927-to-release-22.11
git checkout -b backport-233927-to-release-22.11
ancref=$(git merge-base 8fbdc4e6114795323ad2b74d13e1c842c5618b78 d64a44465772dfad7bce53cab03872609d4fb456)
git cherry-pick -x $ancref..d64a44465772dfad7bce53cab03872609d4fb456
```

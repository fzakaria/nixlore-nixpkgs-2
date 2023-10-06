From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 10:51:14 +0000
Message-ID: <259039.c1750401804@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1750401804
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-259039-to-release-23.05 origin/release-23.05
cd .worktree/backport-259039-to-release-23.05
git checkout -b backport-259039-to-release-23.05
ancref=$(git merge-base 35502f30abc1b59a793926212f5dfcd907cd1fe6 09325d24b685a3ab5507dc906ab4019696d33d59)
git cherry-pick -x $ancref..09325d24b685a3ab5507dc906ab4019696d33d59
```

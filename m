From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 113.0-3 -> 113.0.2-1
Date: Tue, 06 Jun 2023 09:49:28 +0000
Message-ID: <236015.c1578315251@nixpkgs.nixlore.dev>
In-Reply-To: <236015@nixpkgs.nixlore.dev>
References: <236015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236015#issuecomment-1578315251
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-236015-to-release-22.11 origin/release-22.11
cd .worktree/backport-236015-to-release-22.11
git checkout -b backport-236015-to-release-22.11
ancref=$(git merge-base 31cd1b4afbaf0b1e81272ee9c31d1ab606503aed dd6a3acff377ab3133a0adb99335a74e1701c7b7)
git cherry-pick -x $ancref..dd6a3acff377ab3133a0adb99335a74e1701c7b7
```

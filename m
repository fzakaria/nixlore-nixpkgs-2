From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 22.1.6 -> 22.1.7
Date: Wed, 08 Feb 2023 09:00:23 +0000
Message-ID: <207032.c1422253560@nixpkgs.nixlore.dev>
In-Reply-To: <207032@nixpkgs.nixlore.dev>
References: <207032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207032#issuecomment-1422253560
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-207032-to-release-22.11 origin/release-22.11
cd .worktree/backport-207032-to-release-22.11
git checkout -b backport-207032-to-release-22.11
ancref=$(git merge-base fcb6a70dfbeeb6e0d5e7054e1ac2d9def6f0dc5e d2df783515f9c3fe41a91d78ddc927131c10b540)
git cherry-pick -x $ancref..d2df783515f9c3fe41a91d78ddc927131c10b540
```

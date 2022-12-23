From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Linux kernel updates 2022-12-23
Date: Fri, 23 Dec 2022 10:45:19 +0000
Message-ID: <207392.c1363839755@nixpkgs.nixlore.dev>
In-Reply-To: <207392@nixpkgs.nixlore.dev>
References: <207392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207392#issuecomment-1363839755
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-207392-to-release-22.05 origin/release-22.05
cd .worktree/backport-207392-to-release-22.05
git checkout -b backport-207392-to-release-22.05
ancref=$(git merge-base 338bf0b32595915b44f36d7257b0d868daad0e7a 1ecc5414ce18550f6bbd0b4b7945055f23803262)
git cherry-pick -x $ancref..1ecc5414ce18550f6bbd0b4b7945055f23803262
```

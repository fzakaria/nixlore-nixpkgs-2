From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.5.13 -> 1.5.18
Date: Thu, 18 Nov 2021 21:05:16 +0000
Message-ID: <137463.c973270231@nixpkgs.nixlore.dev>
In-Reply-To: <137463@nixpkgs.nixlore.dev>
References: <137463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137463#issuecomment-973270231
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137463-to-release-21.05 origin/release-21.05
cd .worktree/backport-137463-to-release-21.05
git checkout -b backport-137463-to-release-21.05
ancref=$(git merge-base 72dd18cc55f5097d3a0ae808125dc74155891e72 c8e07973c8d3bde01ecec4469da9ab47cbc3457a)
git cherry-pick -x $ancref..c8e07973c8d3bde01ecec4469da9ab47cbc3457a
```

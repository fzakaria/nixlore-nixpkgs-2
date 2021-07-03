From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.26.67 -> 1.26.74
Date: Sat, 03 Jul 2021 12:33:46 +0000
Message-ID: <129075.c873400890@nixpkgs.nixlore.dev>
In-Reply-To: <129075@nixpkgs.nixlore.dev>
References: <129075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129075#issuecomment-873400890
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129075-to-release-21.05 origin/release-21.05
cd .worktree/backport-129075-to-release-21.05
git checkout -b backport-129075-to-release-21.05
ancref=$(git merge-base 7918dc5148d7ce7b7e011a1186051693e14e1a4c 90bd38ba3507785259aa0058e8fefe8b84b54e18)
git cherry-pick -x $ancref..90bd38ba3507785259aa0058e8fefe8b84b54e18
```

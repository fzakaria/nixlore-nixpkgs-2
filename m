From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.20.3004 -> 0.20.3017
Date: Sat, 11 Feb 2023 05:21:18 +0000
Message-ID: <215756.c1426620426@nixpkgs.nixlore.dev>
In-Reply-To: <215756@nixpkgs.nixlore.dev>
References: <215756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215756#issuecomment-1426620426
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215756-to-release-22.11 origin/release-22.11
cd .worktree/backport-215756-to-release-22.11
git checkout -b backport-215756-to-release-22.11
ancref=$(git merge-base ef28602c852604fc9c0381f217938d08e005514f 2f431d194940bcced4469187ee3e031b276f0542)
git cherry-pick -x $ancref..2f431d194940bcced4469187ee3e031b276f0542
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 17:14:18 +0000
Message-ID: <203391.c1332488352@nixpkgs.nixlore.dev>
In-Reply-To: <203391@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#issuecomment-1332488352
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203391-to-release-22.11 origin/release-22.11
cd .worktree/backport-203391-to-release-22.11
git checkout -b backport-203391-to-release-22.11
ancref=$(git merge-base f0c3f994dd0d9476ba2806045738607c0313e0d2 07fe1b987bb6c47dd43fb03c61cc0dea648145b7)
git cherry-pick -x $ancref..07fe1b987bb6c47dd43fb03c61cc0dea648145b7
```

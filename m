From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snipe-it: Add missing upload directories
Date: Wed, 26 Oct 2022 20:19:01 +0000
Message-ID: <187270.c1292606532@nixpkgs.nixlore.dev>
In-Reply-To: <187270@nixpkgs.nixlore.dev>
References: <187270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187270#issuecomment-1292606532
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187270-to-release-22.05 origin/release-22.05
cd .worktree/backport-187270-to-release-22.05
git checkout -b backport-187270-to-release-22.05
ancref=$(git merge-base f9d522d1702be68f9258c41a4762bfd1bf7139ff 8ac339533fe67b680dfe14f0fcecad7cb59d1097)
git cherry-pick -x $ancref..8ac339533fe67b680dfe14f0fcecad7cb59d1097
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: Add update script to keep web vault in sync
Date: Wed, 14 Dec 2022 16:22:03 +0000
Message-ID: <205943.c1351721269@nixpkgs.nixlore.dev>
In-Reply-To: <205943@nixpkgs.nixlore.dev>
References: <205943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205943#issuecomment-1351721269
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205943-to-release-22.11 origin/release-22.11
cd .worktree/backport-205943-to-release-22.11
git checkout -b backport-205943-to-release-22.11
ancref=$(git merge-base 02713e6712c9bd68d0b3cc5a1dd4977661b92009 d37dca5f1474ee08df0e0f17ee2d6d5d39196ee9)
git cherry-pick -x $ancref..d37dca5f1474ee08df0e0f17ee2d6d5d39196ee9
```

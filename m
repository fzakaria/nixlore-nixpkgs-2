From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 31 Dec 2022 21:37:49 +0000
Message-ID: <205636.c1368283067@nixpkgs.nixlore.dev>
In-Reply-To: <205636@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#issuecomment-1368283067
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205636-to-release-22.11 origin/release-22.11
cd .worktree/backport-205636-to-release-22.11
git checkout -b backport-205636-to-release-22.11
ancref=$(git merge-base 7bc51003411d4aebc8b543b2f84da6a0eefa3789 e8e932bc80719114ba6f67dcf69109142a15c68c)
git cherry-pick -x $ancref..e8e932bc80719114ba6f67dcf69109142a15c68c
```

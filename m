From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubikey-manager: 5.0.0 -> 5.0.1
Date: Fri, 10 Feb 2023 01:45:00 +0000
Message-ID: <215271.c1425063173@nixpkgs.nixlore.dev>
In-Reply-To: <215271@nixpkgs.nixlore.dev>
References: <215271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215271#issuecomment-1425063173
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215271-to-release-22.11 origin/release-22.11
cd .worktree/backport-215271-to-release-22.11
git checkout -b backport-215271-to-release-22.11
ancref=$(git merge-base 29cfcee1049894536321db87b8974e8fc2c33836 7e07464c250c9478f4398e81550d7222db5340ac)
git cherry-pick -x $ancref..7e07464c250c9478f4398e81550d7222db5340ac
```

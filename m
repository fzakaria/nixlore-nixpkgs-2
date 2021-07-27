From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Electron
Date: Tue, 27 Jul 2021 08:50:26 +0000
Message-ID: <131642.c887332763@nixpkgs.nixlore.dev>
In-Reply-To: <131642@nixpkgs.nixlore.dev>
References: <131642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131642#issuecomment-887332763
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131642-to-release-21.05 origin/release-21.05
cd .worktree/backport-131642-to-release-21.05
git checkout -b backport-131642-to-release-21.05
ancref=$(git merge-base 69c886888368c123cf582e9343b241847e63be39 5da8361b48f4caab7995f166b7aeb3009ff33a7b)
git cherry-pick -x $ancref..5da8361b48f4caab7995f166b7aeb3009ff33a7b
```

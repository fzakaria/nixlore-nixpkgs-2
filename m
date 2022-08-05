From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-91: 91.11.0 -> 91.12.0
Date: Fri, 05 Aug 2022 08:33:44 +0000
Message-ID: <184581.c1206191426@nixpkgs.nixlore.dev>
In-Reply-To: <184581@nixpkgs.nixlore.dev>
References: <184581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184581#issuecomment-1206191426
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184581-to-release-22.05 origin/release-22.05
cd .worktree/backport-184581-to-release-22.05
git checkout -b backport-184581-to-release-22.05
ancref=$(git merge-base 84cc06af6fc0bfded90c3bafd97c1588fb3c5702 3cdefadeaf6bfbb6b52ee7798152b492c263d311)
git cherry-pick -x $ancref..3cdefadeaf6bfbb6b52ee7798152b492c263d311
```

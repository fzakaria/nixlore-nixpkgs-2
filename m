From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-runtime: 0.20210317.0 -> 0.20210527.0
Date: Tue, 08 Jun 2021 02:19:11 +0000
Message-ID: <126138.c856386451@nixpkgs.nixlore.dev>
In-Reply-To: <126138@nixpkgs.nixlore.dev>
References: <126138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126138#issuecomment-856386451
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-126138-to-release-20.09 origin/release-20.09
cd .worktree/backport-126138-to-release-20.09
git checkout -b backport-126138-to-release-20.09
ancref=$(git merge-base f63332768e57b6d04625e1c930a51185b69ee067 2033f37fb284bd55159ea1650aa93a635caaffb3)
git cherry-pick -x $ancref..2033f37fb284bd55159ea1650aa93a635caaffb3
```

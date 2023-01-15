From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin-unwrapped: 108.0 -> 108.0.2
Date: Sun, 15 Jan 2023 08:56:45 +0000
Message-ID: <209662.c1383093255@nixpkgs.nixlore.dev>
In-Reply-To: <209662@nixpkgs.nixlore.dev>
References: <209662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209662#issuecomment-1383093255
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209662-to-release-22.11 origin/release-22.11
cd .worktree/backport-209662-to-release-22.11
git checkout -b backport-209662-to-release-22.11
ancref=$(git merge-base f38eb6de8f80bd27fbe31613c1bba5d2d17c1525 232a2525935b888f15d10d1a4dfe3c2e9be60bef)
git cherry-pick -x $ancref..232a2525935b888f15d10d1a4dfe3c2e9be60bef
```

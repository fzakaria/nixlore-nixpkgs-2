From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.1.0 -> 6.2.0
Date: Fri, 13 Jan 2023 03:37:17 +0000
Message-ID: <210360.c1381275577@nixpkgs.nixlore.dev>
In-Reply-To: <210360@nixpkgs.nixlore.dev>
References: <210360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210360#issuecomment-1381275577
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210360-to-release-22.11 origin/release-22.11
cd .worktree/backport-210360-to-release-22.11
git checkout -b backport-210360-to-release-22.11
ancref=$(git merge-base 832bdf74072489b8da042f9769a0a2fac9b579c7 32ba93e3672b9e4b75d401921a0b5d5dbc8f72b6)
git cherry-pick -x $ancref..32ba93e3672b9e4b75d401921a0b5d5dbc8f72b6
```

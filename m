From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.6.1 -> 2.7.0
Date: Tue, 26 Apr 2022 10:45:23 +0000
Message-ID: <170274.c1109642074@nixpkgs.nixlore.dev>
In-Reply-To: <170274@nixpkgs.nixlore.dev>
References: <170274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170274#issuecomment-1109642074
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-170274-to-release-21.11 origin/release-21.11
cd .worktree/backport-170274-to-release-21.11
git checkout -b backport-170274-to-release-21.11
ancref=$(git merge-base 3ee2e79f5d2084d02b6b79134c1fd3dc404c1976 0a803ad7098f3074ef266e607d2fd62e4a354c5a)
git cherry-pick -x $ancref..0a803ad7098f3074ef266e607d2fd62e4a354c5a
```

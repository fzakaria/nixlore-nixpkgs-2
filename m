From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer: update lunarequest's name
Date: Tue, 25 Jan 2022 04:05:08 +0000
Message-ID: <156654.c1020789229@nixpkgs.nixlore.dev>
In-Reply-To: <156654@nixpkgs.nixlore.dev>
References: <156654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156654#issuecomment-1020789229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156654-to-release-21.11 origin/release-21.11
cd .worktree/backport-156654-to-release-21.11
git checkout -b backport-156654-to-release-21.11
ancref=$(git merge-base 379e0e806ef6db5d255f44989c5cdc3b85073819 9af8ecce83d8fa7f5cd3be8abf5837560b1aa784)
git cherry-pick -x $ancref..9af8ecce83d8fa7f5cd3be8abf5837560b1aa784
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-62 -> 7.1.1-0
Date: Thu, 09 Mar 2023 21:59:56 +0000
Message-ID: <220358.c1462883006@nixpkgs.nixlore.dev>
In-Reply-To: <220358@nixpkgs.nixlore.dev>
References: <220358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220358#issuecomment-1462883006
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220358-to-release-22.11 origin/release-22.11
cd .worktree/backport-220358-to-release-22.11
git checkout -b backport-220358-to-release-22.11
ancref=$(git merge-base 3347206667327f43867c3dabd3376a74ae0d6b6c 6cdbfcb08621d161f33395fc11470f9cd650ebd2)
git cherry-pick -x $ancref..6cdbfcb08621d161f33395fc11470f9cd650ebd2
```

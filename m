From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Thu, 08 Sep 2022 11:30:19 +0000
Message-ID: <182311.c1240591019@nixpkgs.nixlore.dev>
In-Reply-To: <182311@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#issuecomment-1240591019
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182311-to-release-22.05 origin/release-22.05
cd .worktree/backport-182311-to-release-22.05
git checkout -b backport-182311-to-release-22.05
ancref=$(git merge-base 0fbff09d15022ed0cf933d2412edd55ccf0148ea 817a35be0bfcb9d29146ef89a2d927a315c67f3e)
git cherry-pick -x $ancref..817a35be0bfcb9d29146ef89a2d927a315c67f3e
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.16.14 -> 5.17
Date: Mon, 21 Mar 2022 21:57:48 +0000
Message-ID: <165086.c1074461105@nixpkgs.nixlore.dev>
In-Reply-To: <165086@nixpkgs.nixlore.dev>
References: <165086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165086#issuecomment-1074461105
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165086-to-release-21.11 origin/release-21.11
cd .worktree/backport-165086-to-release-21.11
git checkout -b backport-165086-to-release-21.11
ancref=$(git merge-base 8ce16fcf62095c4a0faab25f27dc3698214ad6c6 6824cfc9a9b10cf4cc3c0b1dcb651439c550dcf3)
git cherry-pick -x $ancref..6824cfc9a9b10cf4cc3c0b1dcb651439c550dcf3
```

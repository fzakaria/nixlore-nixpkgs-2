From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: fix build, add explicit revision
Date: Tue, 25 Jul 2023 08:01:47 +0000
Message-ID: <245334.c1649324409@nixpkgs.nixlore.dev>
In-Reply-To: <245334@nixpkgs.nixlore.dev>
References: <245334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245334#issuecomment-1649324409
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245334-to-release-23.05 origin/release-23.05
cd .worktree/backport-245334-to-release-23.05
git checkout -b backport-245334-to-release-23.05
ancref=$(git merge-base 9516089caec5389f2f7e03acf50e4ef2912bb3e9 5a5ddf79cc75e2f10a8d5b5dbaa31587ad8b6883)
git cherry-pick -x $ancref..5a5ddf79cc75e2f10a8d5b5dbaa31587ad8b6883
```

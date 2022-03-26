From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 477 -> 478
Date: Sat, 26 Mar 2022 14:35:37 +0000
Message-ID: <165643.c1079706612@nixpkgs.nixlore.dev>
In-Reply-To: <165643@nixpkgs.nixlore.dev>
References: <165643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165643#issuecomment-1079706612
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165643-to-release-21.11 origin/release-21.11
cd .worktree/backport-165643-to-release-21.11
git checkout -b backport-165643-to-release-21.11
ancref=$(git merge-base 6af081ad335ae73b41217d2c5b3bdf0acc30aaa5 d224903d163e8ad78b574b8bd8c47bdbddbb0e79)
git cherry-pick -x $ancref..d224903d163e8ad78b574b8bd8c47bdbddbb0e79
```

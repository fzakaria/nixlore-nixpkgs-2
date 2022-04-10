From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: 1.11 -> 1.12
Date: Sun, 10 Apr 2022 12:44:25 +0000
Message-ID: <167784.c1094265535@nixpkgs.nixlore.dev>
In-Reply-To: <167784@nixpkgs.nixlore.dev>
References: <167784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167784#issuecomment-1094265535
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-167784-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-167784-to-staging-21.11
git checkout -b backport-167784-to-staging-21.11
ancref=$(git merge-base 1ebc1944ed5726c871f9af43ad7fae42e673cf4f c4d4de89ddac3e11f4c0e4b3c9f6bd074796cbb3)
git cherry-pick -x $ancref..c4d4de89ddac3e11f4c0e4b3c9f6bd074796cbb3
```

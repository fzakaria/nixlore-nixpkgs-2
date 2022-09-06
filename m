From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.24.3+k3s1 -> 1.24.4+k3s1
Date: Tue, 06 Sep 2022 19:02:56 +0000
Message-ID: <188336.c1238539973@nixpkgs.nixlore.dev>
In-Reply-To: <188336@nixpkgs.nixlore.dev>
References: <188336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188336#issuecomment-1238539973
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-188336-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-188336-to-staging-22.05
git checkout -b backport-188336-to-staging-22.05
ancref=$(git merge-base 09f3503e0f06cd4bf873e4fad9d66ff28b60f4fe 925f53cc9881069cdf7fd980870283f3945deb31)
git cherry-pick -x $ancref..925f53cc9881069cdf7fd980870283f3945deb31
```

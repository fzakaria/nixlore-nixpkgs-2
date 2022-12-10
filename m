From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: 3.83 -> 3.86, nss_latest: 3.85 -> 3.86
Date: Sat, 10 Dec 2022 00:42:00 +0000
Message-ID: <205221.c1344948716@nixpkgs.nixlore.dev>
In-Reply-To: <205221@nixpkgs.nixlore.dev>
References: <205221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205221#issuecomment-1344948716
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-205221-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-205221-to-staging-22.05
git checkout -b backport-205221-to-staging-22.05
ancref=$(git merge-base ce0f61b350e44e86929651e6aef30b0fca151475 c13ed541dbd016b9132de3ba55f88b5b1b626d3b)
git cherry-pick -x $ancref..c13ed541dbd016b9132de3ba55f88b5b1b626d3b
```

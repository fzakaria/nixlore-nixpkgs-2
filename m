From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.308.0 -> 2.309.0
Date: Wed, 20 Sep 2023 13:55:15 +0000
Message-ID: <255898.c1727785320@nixpkgs.nixlore.dev>
In-Reply-To: <255898@nixpkgs.nixlore.dev>
References: <255898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255898#issuecomment-1727785320
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255898-to-release-23.05 origin/release-23.05
cd .worktree/backport-255898-to-release-23.05
git checkout -b backport-255898-to-release-23.05
ancref=$(git merge-base f3a5b0b5db2ecb9e1719f85585ec259b024a9221 5ee9b315dcc6b510fde80c7896807e03023611c7)
git cherry-pick -x $ancref..5ee9b315dcc6b510fde80c7896807e03023611c7
```

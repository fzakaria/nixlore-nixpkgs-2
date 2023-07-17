From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.22.0 -> 1.22.1
Date: Mon, 17 Jul 2023 21:39:50 +0000
Message-ID: <241484.c1638923175@nixpkgs.nixlore.dev>
In-Reply-To: <241484@nixpkgs.nixlore.dev>
References: <241484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241484#issuecomment-1638923175
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241484-to-release-23.05 origin/release-23.05
cd .worktree/backport-241484-to-release-23.05
git checkout -b backport-241484-to-release-23.05
ancref=$(git merge-base c6fb584988ff69223a77961036ff2a4a83fedad2 748309b4ae952c7e557d1bdfab37cb2997987cac)
git cherry-pick -x $ancref..748309b4ae952c7e557d1bdfab37cb2997987cac
```

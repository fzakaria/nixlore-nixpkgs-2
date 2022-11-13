From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: 2.9.0.beta10 -> 2.9.0.beta11
Date: Sun, 13 Nov 2022 22:42:43 +0000
Message-ID: <199070.c1312841332@nixpkgs.nixlore.dev>
In-Reply-To: <199070@nixpkgs.nixlore.dev>
References: <199070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199070#issuecomment-1312841332
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199070-to-release-22.05 origin/release-22.05
cd .worktree/backport-199070-to-release-22.05
git checkout -b backport-199070-to-release-22.05
ancref=$(git merge-base b9c15427991e8faf382cb2a8fe40a6d9f0c45934 e9f3ebbc172967a637a4911b4eb042e3f4b8d450)
git cherry-pick -x $ancref..e9f3ebbc172967a637a4911b4eb042e3f4b8d450
```

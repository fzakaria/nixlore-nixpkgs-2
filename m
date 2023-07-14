From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 10.01.1 -> 10.01.2
Date: Fri, 14 Jul 2023 19:25:35 +0000
Message-ID: <243316.c1636315135@nixpkgs.nixlore.dev>
In-Reply-To: <243316@nixpkgs.nixlore.dev>
References: <243316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243316#issuecomment-1636315135
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-243316-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-243316-to-staging-23.05
git checkout -b backport-243316-to-staging-23.05
ancref=$(git merge-base 3020304ac52f07e3d314e3a339fc73cc94079b7c cd5749c5b05da7cf1b7053391e8918eaa26a9079)
git cherry-pick -x $ancref..cd5749c5b05da7cf1b7053391e8918eaa26a9079
```

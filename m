From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.43.1 -> 3.43.2
Date: Mon, 20 Nov 2023 17:50:15 +0000
Message-ID: <260352.c1819540264@nixpkgs.nixlore.dev>
In-Reply-To: <260352@nixpkgs.nixlore.dev>
References: <260352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260352#issuecomment-1819540264
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-260352-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-260352-to-staging-23.05
git switch --create backport-260352-to-staging-23.05
git cherry-pick -x 35503309a8acc35d27d12b7c389c9c601bf70747
```

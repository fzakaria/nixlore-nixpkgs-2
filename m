From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernels 2021-11-18
Date: Fri, 19 Nov 2021 19:20:55 +0000
Message-ID: <146444.c974342719@nixpkgs.nixlore.dev>
In-Reply-To: <146444@nixpkgs.nixlore.dev>
References: <146444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146444#issuecomment-974342719
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146444-to-release-21.05 origin/release-21.05
cd .worktree/backport-146444-to-release-21.05
git checkout -b backport-146444-to-release-21.05
ancref=$(git merge-base be6b1ae5f6e00aae0aa491f0cc54d4c9f97a8eff 170255c3a335db242970aebfaf277b7cefeb2c35)
git cherry-pick -x $ancref..170255c3a335db242970aebfaf277b7cefeb2c35
```

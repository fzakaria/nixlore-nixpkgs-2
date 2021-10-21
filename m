From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.30.89 -> 1.31.87
Date: Thu, 21 Oct 2021 09:23:07 +0000
Message-ID: <142302.c948423352@nixpkgs.nixlore.dev>
In-Reply-To: <142302@nixpkgs.nixlore.dev>
References: <142302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142302#issuecomment-948423352
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142302-to-release-21.05 origin/release-21.05
cd .worktree/backport-142302-to-release-21.05
git checkout -b backport-142302-to-release-21.05
ancref=$(git merge-base a9b7ae8883026a5f613a3813c3625a14eb376726 d63404e9609dff30e2c4b7d5e38f4dedcd9a669e)
git cherry-pick -x $ancref..d63404e9609dff30e2c4b7d5e38f4dedcd9a669e
```

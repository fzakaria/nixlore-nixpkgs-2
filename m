From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Discourse: add plugins: assign, chat-integration, docs, prometheus, saved-searches
Date: Sun, 31 Oct 2021 12:05:09 +0000
Message-ID: <140904.c955687222@nixpkgs.nixlore.dev>
In-Reply-To: <140904@nixpkgs.nixlore.dev>
References: <140904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140904#issuecomment-955687222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140904-to-release-21.05 origin/release-21.05
cd .worktree/backport-140904-to-release-21.05
git checkout -b backport-140904-to-release-21.05
ancref=$(git merge-base 7a5e666b12d045507165f5cdff7d9c3b578a0399 34ba7d2fdc6bc624324758b493e8c90fc0eb388e)
git cherry-pick -x $ancref..34ba7d2fdc6bc624324758b493e8c90fc0eb388e
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.3.1 -> 1.3.2
Date: Thu, 14 Sep 2023 19:06:31 +0000
Message-ID: <255102.c1719992424@nixpkgs.nixlore.dev>
In-Reply-To: <255102@nixpkgs.nixlore.dev>
References: <255102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255102#issuecomment-1719992424
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-255102-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-255102-to-staging-23.05
git checkout -b backport-255102-to-staging-23.05
ancref=$(git merge-base 4a027948f943c5e81d32b1ca70a86aa64cb7bae3 6cb2474327e3941c31f170de34d8a97c9871ea4f)
git cherry-pick -x $ancref..6cb2474327e3941c31f170de34d8a97c9871ea4f
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.63 -> 0.3.64
Date: Fri, 13 Jan 2023 12:09:38 +0000
Message-ID: <210351.c1381767617@nixpkgs.nixlore.dev>
In-Reply-To: <210351@nixpkgs.nixlore.dev>
References: <210351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210351#issuecomment-1381767617
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-210351-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-210351-to-staging-22.11
git checkout -b backport-210351-to-staging-22.11
ancref=$(git merge-base a113c6f06fa49e7a50c2477f13ed5167e11d28fc 202c6e5720546835d377f9380ea8dfb24cf7b46f)
git cherry-pick -x $ancref..202c6e5720546835d377f9380ea8dfb24cf7b46f
```

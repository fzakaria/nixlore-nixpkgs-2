From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: 3.6.0 -> 3.6.1
Date: Thu, 14 Apr 2022 13:11:49 +0000
Message-ID: <168470.c1099171367@nixpkgs.nixlore.dev>
In-Reply-To: <168470@nixpkgs.nixlore.dev>
References: <168470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168470#issuecomment-1099171367
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-168470-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-168470-to-staging-21.11
git checkout -b backport-168470-to-staging-21.11
ancref=$(git merge-base 7186bdfcf9bb783f40aaf495e2bdeda8e9a576be 46fe96c68d1d521210afa04e91f4b1d371bb5e2a)
git cherry-pick -x $ancref..46fe96c68d1d521210afa04e91f4b1d371bb5e2a
```

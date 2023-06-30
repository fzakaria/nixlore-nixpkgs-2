From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.41.0 -> 1.42.0
Date: Fri, 30 Jun 2023 03:11:41 +0000
Message-ID: <240439.c1614055351@nixpkgs.nixlore.dev>
In-Reply-To: <240439@nixpkgs.nixlore.dev>
References: <240439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240439#issuecomment-1614055351
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240439-to-release-23.05 origin/release-23.05
cd .worktree/backport-240439-to-release-23.05
git checkout -b backport-240439-to-release-23.05
ancref=$(git merge-base d7a27f31892896029919f71f1d2353bc5147c433 5253398b78bd4e024fd766588cf18a79bf9a1aa2)
git cherry-pick -x $ancref..5253398b78bd4e024fd766588cf18a79bf9a1aa2
```

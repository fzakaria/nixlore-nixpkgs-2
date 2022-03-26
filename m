From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: 2.0.6 -> 2.2.0
Date: Sat, 26 Mar 2022 11:23:33 +0000
Message-ID: <165182.c1079665848@nixpkgs.nixlore.dev>
In-Reply-To: <165182@nixpkgs.nixlore.dev>
References: <165182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165182#issuecomment-1079665848
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165182-to-release-21.11 origin/release-21.11
cd .worktree/backport-165182-to-release-21.11
git checkout -b backport-165182-to-release-21.11
ancref=$(git merge-base cf7556eea5a1477c87dbb4caf90cb896ec4d6ee8 90e831473c469efbc7414db16f7baffdbb538bfc)
git cherry-pick -x $ancref..90e831473c469efbc7414db16f7baffdbb538bfc
```

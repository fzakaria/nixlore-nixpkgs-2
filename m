From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Mark broken kernel modules for Linux 5.17
Date: Mon, 21 Mar 2022 13:27:18 +0000
Message-ID: <165087.c1073896777@nixpkgs.nixlore.dev>
In-Reply-To: <165087@nixpkgs.nixlore.dev>
References: <165087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165087#issuecomment-1073896777
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165087-to-release-21.11 origin/release-21.11
cd .worktree/backport-165087-to-release-21.11
git checkout -b backport-165087-to-release-21.11
ancref=$(git merge-base 19d4f7dc485f74109bd66ef74231285ff797a823 ed211dbed3cc6128f704274c9db734bf9288e725)
git cherry-pick -x $ancref..ed211dbed3cc6128f704274c9db734bf9288e725
```

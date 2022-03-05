From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable some basic tests
Date: Sat, 05 Mar 2022 01:38:14 +0000
Message-ID: <144946.c1059643665@nixpkgs.nixlore.dev>
In-Reply-To: <144946@nixpkgs.nixlore.dev>
References: <144946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144946#issuecomment-1059643665
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-144946-to-release-21.11 origin/release-21.11
cd .worktree/backport-144946-to-release-21.11
git checkout -b backport-144946-to-release-21.11
ancref=$(git merge-base df68f3a71e458fb6b1c461d4278554acd8e32ec4 5adc3817a0d658252131b3fe3df08ca134551ebd)
git cherry-pick -x $ancref..5adc3817a0d658252131b3fe3df08ca134551ebd
```

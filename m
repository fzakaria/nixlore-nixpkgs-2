From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openslp: Mark known vulnerable
Date: Wed, 26 Apr 2023 11:27:44 +0000
Message-ID: <228163.c1523258910@nixpkgs.nixlore.dev>
In-Reply-To: <228163@nixpkgs.nixlore.dev>
References: <228163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228163#issuecomment-1523258910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-228163-to-release-22.11 origin/release-22.11
cd .worktree/backport-228163-to-release-22.11
git checkout -b backport-228163-to-release-22.11
ancref=$(git merge-base 5167d6f405c450221daf839c02393a81145490b5 aa8c9e7d23dbd3844d26c36e914557b9477bee71)
git cherry-pick -x $ancref..aa8c9e7d23dbd3844d26c36e914557b9477bee71
```

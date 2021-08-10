From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.28.6 -> 1.28.8
Date: Tue, 10 Aug 2021 12:41:28 +0000
Message-ID: <132805.c895994733@nixpkgs.nixlore.dev>
In-Reply-To: <132805@nixpkgs.nixlore.dev>
References: <132805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132805#issuecomment-895994733
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-132805-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-132805-to-staging-21.05
git checkout -b backport-132805-to-staging-21.05
ancref=$(git merge-base eccbf31e0503e8153c9ccec0ff30446028e61221 832287ede63e739f96c4e7f236da9fa05977de9a)
git cherry-pick -x $ancref..832287ede63e739f96c4e7f236da9fa05977de9a
```

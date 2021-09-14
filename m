From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Tue, 14 Sep 2021 15:56:30 +0000
Message-ID: <132860.c919286470@nixpkgs.nixlore.dev>
In-Reply-To: <132860@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#issuecomment-919286470
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132860-to-release-21.05 origin/release-21.05
cd .worktree/backport-132860-to-release-21.05
git checkout -b backport-132860-to-release-21.05
ancref=$(git merge-base 143fe598ba755c98959c3d586ee56595a8acf7c1 6d0da63aecb701cead9322806550e44a4f82c760)
git cherry-pick -x $ancref..6d0da63aecb701cead9322806550e44a4f82c760
```

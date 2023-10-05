From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Discourse and Discourse plugins
Date: Thu, 05 Oct 2023 14:25:21 +0000
Message-ID: <257294.c1749017789@nixpkgs.nixlore.dev>
In-Reply-To: <257294@nixpkgs.nixlore.dev>
References: <257294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257294#issuecomment-1749017789
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257294-to-release-23.05 origin/release-23.05
cd .worktree/backport-257294-to-release-23.05
git checkout -b backport-257294-to-release-23.05
ancref=$(git merge-base ad69bc581b2e3c90dc397ddfc1df7369c19e2ba6 80bd53412a43e86d9fcd8291214d0a005444102d)
git cherry-pick -x $ancref..80bd53412a43e86d9fcd8291214d0a005444102d
```

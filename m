From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Thu, 31 Aug 2023 14:21:27 +0000
Message-ID: <252244.c1701148862@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1701148862
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252244-to-release-23.05 origin/release-23.05
cd .worktree/backport-252244-to-release-23.05
git checkout -b backport-252244-to-release-23.05
ancref=$(git merge-base e35f1fd9763f2b11b3f723b88287949cc2afd37c 685ad962ca44236b111be55fae057fbc435cc97e)
git cherry-pick -x $ancref..685ad962ca44236b111be55fae057fbc435cc97e
```

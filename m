From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: 91.5.0 -> 91.6.0
Date: Wed, 09 Feb 2022 13:57:40 +0000
Message-ID: <158765.c1033788172@nixpkgs.nixlore.dev>
In-Reply-To: <158765@nixpkgs.nixlore.dev>
References: <158765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158765#issuecomment-1033788172
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158765-to-release-21.11 origin/release-21.11
cd .worktree/backport-158765-to-release-21.11
git checkout -b backport-158765-to-release-21.11
ancref=$(git merge-base c9fd5b70d716fcbbb2964fc15239b34d816ecca1 3e75cee1989ac1f24c88c85436523dfb6e97d777)
git cherry-pick -x $ancref..3e75cee1989ac1f24c88c85436523dfb6e97d777
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.6.4 -> 5.6.8
Date: Sun, 24 Apr 2022 17:40:59 +0000
Message-ID: <170088.c1107885893@nixpkgs.nixlore.dev>
In-Reply-To: <170088@nixpkgs.nixlore.dev>
References: <170088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170088#issuecomment-1107885893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-170088-to-release-21.11 origin/release-21.11
cd .worktree/backport-170088-to-release-21.11
git checkout -b backport-170088-to-release-21.11
ancref=$(git merge-base 321d47abe79bd3053713735a314f9f8dc7ae5531 85d729d4e52f735ca6c01698c9080be1e9cc57de)
git cherry-pick -x $ancref..85d729d4e52f735ca6c01698c9080be1e9cc57de
```

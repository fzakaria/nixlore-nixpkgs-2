From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add wdz team
Date: Mon, 25 Sep 2023 12:58:21 +0000
Message-ID: <254753.c1733661724@nixpkgs.nixlore.dev>
In-Reply-To: <254753@nixpkgs.nixlore.dev>
References: <254753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254753#issuecomment-1733661724
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254753-to-release-23.05 origin/release-23.05
cd .worktree/backport-254753-to-release-23.05
git checkout -b backport-254753-to-release-23.05
ancref=$(git merge-base 6544b5a7a721c9f1d6ad2039d561f760443286a8 b5f730c20fb397e824c25b1b3369821a70757f1d)
git cherry-pick -x $ancref..b5f730c20fb397e824c25b1b3369821a70757f1d
```

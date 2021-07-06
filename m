From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeself: disable tests for now, working around #110149
Date: Tue, 06 Jul 2021 19:12:23 +0000
Message-ID: <129412.c875015444@nixpkgs.nixlore.dev>
In-Reply-To: <129412@nixpkgs.nixlore.dev>
References: <129412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129412#issuecomment-875015444
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129412-to-release-21.05 origin/release-21.05
cd .worktree/backport-129412-to-release-21.05
git checkout -b backport-129412-to-release-21.05
ancref=$(git merge-base 8eece9104370f5397b8d2e2a15129b77146589bb f526256a6f2e7eacc564347a35a86218065ca1ed)
git cherry-pick -x $ancref..f526256a6f2e7eacc564347a35a86218065ca1ed
```

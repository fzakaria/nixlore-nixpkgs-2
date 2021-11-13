From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.20.0 -> 4.21.1
Date: Sat, 13 Nov 2021 10:56:11 +0000
Message-ID: <145583.c968049854@nixpkgs.nixlore.dev>
In-Reply-To: <145583@nixpkgs.nixlore.dev>
References: <145583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145583#issuecomment-968049854
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145583-to-release-21.05 origin/release-21.05
cd .worktree/backport-145583-to-release-21.05
git checkout -b backport-145583-to-release-21.05
ancref=$(git merge-base a1b8eb4a30e32553f47ddfb185816f587ba08bbc 1dcf13316520f1d6cf20380e0ccff77a8b5c4621)
git cherry-pick -x $ancref..1dcf13316520f1d6cf20380e0ccff77a8b5c4621
```

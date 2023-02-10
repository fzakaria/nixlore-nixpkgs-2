From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linux kernel updates 2023-02-10
Date: Fri, 10 Feb 2023 12:47:31 +0000
Message-ID: <215674.c1425763727@nixpkgs.nixlore.dev>
In-Reply-To: <215674@nixpkgs.nixlore.dev>
References: <215674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215674#issuecomment-1425763727
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215674-to-release-22.11 origin/release-22.11
cd .worktree/backport-215674-to-release-22.11
git checkout -b backport-215674-to-release-22.11
ancref=$(git merge-base 12aa304e68b4e86c7b081616ebe13e6c6abd668e 98e4c1f8cf7af271edecc60f0b5f7a8236068d49)
git cherry-pick -x $ancref..98e4c1f8cf7af271edecc60f0b5f7a8236068d49
```

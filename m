From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: 2.0.11 -> 2.0.12
Date: Tue, 24 Jan 2023 14:16:07 +0000
Message-ID: <212428.c1402021518@nixpkgs.nixlore.dev>
In-Reply-To: <212428@nixpkgs.nixlore.dev>
References: <212428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212428#issuecomment-1402021518
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212428-to-release-22.11 origin/release-22.11
cd .worktree/backport-212428-to-release-22.11
git checkout -b backport-212428-to-release-22.11
ancref=$(git merge-base 5e46415165e1e0531a4b44b8ab3a3cd17ce9918f 6676ae8874261ef31c58db3e84ff605f8e7566c2)
git cherry-pick -x $ancref..6676ae8874261ef31c58db3e84ff605f8e7566c2
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: update
Date: Tue, 16 May 2023 16:02:01 +0000
Message-ID: <231352.c1549953631@nixpkgs.nixlore.dev>
In-Reply-To: <231352@nixpkgs.nixlore.dev>
References: <231352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352#issuecomment-1549953631
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-231352-to-release-22.11 origin/release-22.11
cd .worktree/backport-231352-to-release-22.11
git checkout -b backport-231352-to-release-22.11
ancref=$(git merge-base 0a737c52e6be6d59cdf8701946d2a5cbd1da0f07 99c8d675d2986be0fa262c01b3b6374dcad9da1e)
git cherry-pick -x $ancref..99c8d675d2986be0fa262c01b3b6374dcad9da1e
```

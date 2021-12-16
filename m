From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.18 -> 1.18.1 (CVE-2021-44228)
Date: Thu, 16 Dec 2021 14:35:34 +0000
Message-ID: <150210.c995874570@nixpkgs.nixlore.dev>
In-Reply-To: <150210@nixpkgs.nixlore.dev>
References: <150210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150210#issuecomment-995874570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150210-to-release-21.05 origin/release-21.05
cd .worktree/backport-150210-to-release-21.05
git checkout -b backport-150210-to-release-21.05
ancref=$(git merge-base b20158068b96fed847b15d6da4465b297cd8d4be b835bec4d74f47d802031cb129cd0abe6c5f95cc)
git cherry-pick -x $ancref..b835bec4d74f47d802031cb129cd0abe6c5f95cc
```

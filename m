From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 15 Mar 2022 11:18:25 +0000
Message-ID: <163352.c1067865608@nixpkgs.nixlore.dev>
In-Reply-To: <163352@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#issuecomment-1067865608
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163352-to-release-21.11 origin/release-21.11
cd .worktree/backport-163352-to-release-21.11
git checkout -b backport-163352-to-release-21.11
ancref=$(git merge-base aee602ac0ee907c7b7d0a15c815b29d098a0bbd7 899f1131d406ee4881b8e3962b14f06e2219cb87)
git cherry-pick -x $ancref..899f1131d406ee4881b8e3962b14f06e2219cb87
```

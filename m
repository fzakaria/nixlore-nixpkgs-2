From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat: 1.9.0-sc.1 -> 1.9.7-sc.1
Date: Mon, 13 Dec 2021 18:11:30 +0000
Message-ID: <150562.c992738773@nixpkgs.nixlore.dev>
In-Reply-To: <150562@nixpkgs.nixlore.dev>
References: <150562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150562#issuecomment-992738773
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150562-to-release-21.05 origin/release-21.05
cd .worktree/backport-150562-to-release-21.05
git checkout -b backport-150562-to-release-21.05
ancref=$(git merge-base fe9611259761e7d0f5d58ab66518991b5f39860a 127a5753d338663f25ec04de7b84fe066d80f57e)
git cherry-pick -x $ancref..127a5753d338663f25ec04de7b84fe066d80f57e
```

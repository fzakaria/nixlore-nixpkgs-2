From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_0: drop
Date: Mon, 23 Jan 2023 10:46:02 +0000
Message-ID: <212143.c1400141905@nixpkgs.nixlore.dev>
In-Reply-To: <212143@nixpkgs.nixlore.dev>
References: <212143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212143#issuecomment-1400141905
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212143-to-release-22.11 origin/release-22.11
cd .worktree/backport-212143-to-release-22.11
git checkout -b backport-212143-to-release-22.11
ancref=$(git merge-base 5bd1073f47c5e0229a70dcd764d1fceeafb5cd58 48665a415038e5e04d8bef71c447e60077dba501)
git cherry-pick -x $ancref..48665a415038e5e04d8bef71c447e60077dba501
```

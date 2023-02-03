From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.0 -> 2.8.2
Date: Fri, 03 Feb 2023 01:01:43 +0000
Message-ID: <210892.c1414570695@nixpkgs.nixlore.dev>
In-Reply-To: <210892@nixpkgs.nixlore.dev>
References: <210892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210892#issuecomment-1414570695
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210892-to-release-22.11 origin/release-22.11
cd .worktree/backport-210892-to-release-22.11
git checkout -b backport-210892-to-release-22.11
ancref=$(git merge-base b926430adf3583e3236c68f4c4e3e3e7233e22eb 33397faec9d1e7672605afdff749b6a9d6378d02)
git cherry-pick -x $ancref..33397faec9d1e7672605afdff749b6a9d6378d02
```

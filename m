From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.10.0 -> 14.10.1
Date: Fri, 06 May 2022 10:28:45 +0000
Message-ID: <171793.c1119474536@nixpkgs.nixlore.dev>
In-Reply-To: <171793@nixpkgs.nixlore.dev>
References: <171793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171793#issuecomment-1119474536
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171793-to-release-21.11 origin/release-21.11
cd .worktree/backport-171793-to-release-21.11
git checkout -b backport-171793-to-release-21.11
ancref=$(git merge-base 2ed64218038f336032794b44016ef7fde7e352ee 2087235fe27839061504f5aa3ab37adc1639d6c4)
git cherry-pick -x $ancref..2087235fe27839061504f5aa3ab37adc1639d6c4
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 102.0.1-1 -> 103.0-3
Date: Fri, 29 Jul 2022 17:40:30 +0000
Message-ID: <182904.c1199792984@nixpkgs.nixlore.dev>
In-Reply-To: <182904@nixpkgs.nixlore.dev>
References: <182904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182904#issuecomment-1199792984
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182904-to-release-22.05 origin/release-22.05
cd .worktree/backport-182904-to-release-22.05
git checkout -b backport-182904-to-release-22.05
ancref=$(git merge-base 80a8ba206d3f70da1242da2ad9cc360195d43539 4042f5e34bcc44d85c401d4dd997930fa9b6fbff)
git cherry-pick -x $ancref..4042f5e34bcc44d85c401d4dd997930fa9b6fbff
```

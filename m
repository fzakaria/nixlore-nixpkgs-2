From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.0 -> 6.0.1
Date: Tue, 09 Aug 2022 08:03:43 +0000
Message-ID: <184741.c1209048538@nixpkgs.nixlore.dev>
In-Reply-To: <184741@nixpkgs.nixlore.dev>
References: <184741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184741#issuecomment-1209048538
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184741-to-release-22.05 origin/release-22.05
cd .worktree/backport-184741-to-release-22.05
git checkout -b backport-184741-to-release-22.05
ancref=$(git merge-base d2042f91c1ad953825556be3ec2e53cf9a91fc77 6cf054449b58fbdc19c97f0f9f136beb789eae94)
git cherry-pick -x $ancref..6cf054449b58fbdc19c97f0f9f136beb789eae94
```

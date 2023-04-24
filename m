From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: init
Date: Mon, 24 Apr 2023 13:24:20 +0000
Message-ID: <227925.c1520155223@nixpkgs.nixlore.dev>
In-Reply-To: <227925@nixpkgs.nixlore.dev>
References: <227925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227925#issuecomment-1520155223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227925-to-release-22.11 origin/release-22.11
cd .worktree/backport-227925-to-release-22.11
git checkout -b backport-227925-to-release-22.11
ancref=$(git merge-base 372e0f8efc5ee4d73ab7197c0312e7ee9d13d997 15fdac8845e9a1f43a028056f1a81eb2e76a9574)
git cherry-pick -x $ancref..15fdac8845e9a1f43a028056f1a81eb2e76a9574
```

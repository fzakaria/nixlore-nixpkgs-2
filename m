From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snowflake-proxy: init
Date: Fri, 04 Mar 2022 14:45:55 +0000
Message-ID: <162661.c1059224969@nixpkgs.nixlore.dev>
In-Reply-To: <162661@nixpkgs.nixlore.dev>
References: <162661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162661#issuecomment-1059224969
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162661-to-release-21.11 origin/release-21.11
cd .worktree/backport-162661-to-release-21.11
git checkout -b backport-162661-to-release-21.11
ancref=$(git merge-base 86a48d31bf0ae616c7305103b7fa8ded6963802f 213ad424115965becc39c8ededdd2c85eca1fd58)
git cherry-pick -x $ancref..213ad424115965becc39c8ededdd2c85eca1fd58
```

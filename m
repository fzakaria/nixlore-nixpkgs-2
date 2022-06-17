From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.7.3 -> 2.7.8
Date: Fri, 17 Jun 2022 04:26:01 +0000
Message-ID: <177953.c1158477365@nixpkgs.nixlore.dev>
In-Reply-To: <177953@nixpkgs.nixlore.dev>
References: <177953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177953#issuecomment-1158477365
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177953-to-release-22.05 origin/release-22.05
cd .worktree/backport-177953-to-release-22.05
git checkout -b backport-177953-to-release-22.05
ancref=$(git merge-base 1829c5b002d128c9c94f43d8b11c0added3863eb a58388770eaceaf735d198c848302aa7088ad23f)
git cherry-pick -x $ancref..a58388770eaceaf735d198c848302aa7088ad23f
```

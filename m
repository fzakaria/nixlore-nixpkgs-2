From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmplay2: 22.06.16 -> 22.08.21
Date: Thu, 25 Aug 2022 01:58:57 +0000
Message-ID: <188100.c1226680764@nixpkgs.nixlore.dev>
In-Reply-To: <188100@nixpkgs.nixlore.dev>
References: <188100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188100#issuecomment-1226680764
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188100-to-release-22.05 origin/release-22.05
cd .worktree/backport-188100-to-release-22.05
git checkout -b backport-188100-to-release-22.05
ancref=$(git merge-base eebaf0c7eee224ae7540bb8981dc26656131f954 399f115fcd2d043a8c42a9db5b744c80cd738c61)
git cherry-pick -x $ancref..399f115fcd2d043a8c42a9db5b744c80cd738c61
```
